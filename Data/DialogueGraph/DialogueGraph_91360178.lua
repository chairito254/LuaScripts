-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91360178.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91360178,
	nodes = {
		{
			kind = 8,
			flowOut = {
				Start = {
					{
						nodeId = 39,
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
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					toplogoComList = {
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
						vlog = true,
						teamSpeech = true,
						quest = true,
						photo = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 34,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 40,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 25,
			fields = {
				condition = {
					"QUEST_STATE",
					6602086,
					nil,
					"=",
					4
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 4,
						portId = "In"
					}
				},
				True = {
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
				dialogueIdVInput = 6602061,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 3.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 2,
				portCount = 1,
				npcStaticId = -1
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
			kind = 7,
			fields = {
				dialogueId = 6602062
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 53,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602063,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 6.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 2,
				portCount = 2,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 7,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 31,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 6602065
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 71,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602066,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 9.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 64,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602067,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 10.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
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
				dialogueIdVInput = 6602068,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 0,
				matchAudioDuration = true,
				duration = 9.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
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
				dialogueIdVInput = 6602069,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 9.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				portCount = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 139,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602070,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 9.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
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
				dialogueIdVInput = 6602071,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 7.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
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
				dialogueIdVInput = 6602072,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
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
				portCount = 1,
				npcStaticId = -1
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
				dialogueIdVInput = 6602073,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 11.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 4,
				portCount = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 91,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602074,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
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
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 93,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602075,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 5.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				portCount = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 96,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602076,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 7.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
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
				dialogueIdVInput = 6602077,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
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
				portCount = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 97,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602078,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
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
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 100,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602079,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 5.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 102,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6602080,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 9.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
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
				}
			}
		},
		{
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6602081,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 10,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				portCount = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 113,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6602082,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 6.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 2,
				portCount = 1,
				npcStaticId = -1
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
				}
			}
		},
		[28] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602086,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 0,
				matchAudioDuration = true,
				duration = 3.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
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
				}
			}
		},
		[29] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602087,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 91311028,
				matchAudioDuration = true,
				duration = 4.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 162,
						portId = "In"
					}
				}
			}
		},
		[31] = {
			kind = 7,
			fields = {
				dialogueId = 6602064
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 73,
						portId = "In"
					}
				}
			}
		},
		[32] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602143,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020023,
				matchAudioDuration = true,
				duration = 5.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 2,
				portCount = 1,
				npcStaticId = -1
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
		[33] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[34] = {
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
						nodeId = 33,
						portId = "End"
					}
				}
			}
		},
		[35] = {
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
						nodeId = 167,
						portId = "In"
					}
				}
			}
		},
		[38] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 3,
						portId = "In"
					}
				}
			}
		},
		[39] = {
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
						nodeId = 35,
						portId = "In"
					}
				}
			}
		},
		[40] = {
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
						nodeId = 41,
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
						nodeId = 46,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 47,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 49,
						portId = "In"
					}
				}
			}
		},
		[41] = {
			kind = 4,
			fields = {
				delayTime = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 38,
						portId = "In"
					}
				}
			}
		},
		[42] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91311026,
				targetEulerAngleVInput = {
					0,
					342.91,
					0
				},
				targetPositionVInput = {
					911.223,
					117.308,
					-388.211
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
						nodeId = 48,
						portId = "In"
					}
				}
			}
		},
		[44] = {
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
						nodeId = 171,
						portId = "In"
					}
				}
			}
		},
		[46] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					902.644,
					118.985,
					-378.519
				},
				rotationVInput = {
					3.066,
					135.408,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 307,
				fStop = 10,
				cameraId = 91655093,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 52,
						portId = "In"
					}
				}
			}
		},
		[47] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					111.67,
					0
				},
				targetPositionVInput = {
					908.211,
					117.308,
					-382.872
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			}
		},
		[48] = {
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
						nodeId = 44,
						portId = "In"
					}
				}
			}
		},
		[49] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91311028,
				targetEulerAngleVInput = {
					0,
					158.467,
					0
				},
				targetPositionVInput = {
					909.468,
					117.308,
					-382.239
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
						nodeId = 50,
						portId = "In"
					}
				}
			}
		},
		[50] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91353956,
				targetEulerAngleVInput = {
					0,
					175.913,
					0
				},
				targetPositionVInput = {
					910.291,
					117.308,
					-382.409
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
						nodeId = 51,
						portId = "In"
					}
				}
			}
		},
		[51] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91311030,
				targetEulerAngleVInput = {
					0,
					124.815,
					0
				},
				targetPositionVInput = {
					907.813,
					117.308,
					-383.482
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
						nodeId = 112,
						portId = "In"
					}
				}
			}
		},
		[52] = {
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
					905.169,
					119.205,
					-376.695
				},
				rotationVInput = {
					4.27,
					156.206,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91655137,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[53] = {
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
						nodeId = 6,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 61,
						portId = "0"
					}
				},
				["2"] = {
					{
						nodeId = 56,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 57,
						portId = "In"
					}
				}
			}
		},
		[54] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_Shrug",
				speedVInput = 1.5,
				staticIdVInput = 91311026
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020023,
				processingTime = 4.833,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[55] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					907.9,
					118.393,
					-379.83
				},
				rotationVInput = {
					0.032,
					164.801,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 290,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 574,
				fStop = 15,
				cameraId = 91655147,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 60,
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
						nodeId = 55,
						portId = "In"
					}
				}
			}
		},
		[57] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = 91311026
			},
			flowIn = {
				In = 0
			}
		},
		[58] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91311026,
				targetEulerAngleVInput = {
					0,
					-40,
					0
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
		[60] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					907.9,
					118.393,
					-379.83
				},
				rotationVInput = {
					0.032,
					163.426,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 290,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 574,
				fStop = 15,
				cameraId = 91655175,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[61] = {
			kind = 35,
			fields = {
				maxAwaitTime = -1,
				portCount = 2
			},
			flowIn = {
				["0"] = 0,
				["1"] = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 58,
						portId = "In"
					}
				}
			}
		},
		[62] = {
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
						nodeId = 8,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 66,
						portId = "In"
					}
				}
			}
		},
		[63] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Introduce",
				loopDurationVInput = 999,
				speedVInput = 2,
				staticIdVInput = 91311026
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020023,
				processingTime = 5.867,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[64] = {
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
						nodeId = 9,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 63,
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
						nodeId = 168,
						portId = "In"
					}
				}
			}
		},
		[65] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Introduce",
				staticIdVInput = 2
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 303,
				processingTime = 2.7,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[66] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Righthand",
				staticIdVInput = 91311026
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020023,
				processingTime = 11,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[69] = {
			kind = 4,
			fields = {
				delayTime = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 62,
						portId = "In"
					}
				}
			}
		},
		[70] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 69,
						portId = "In"
					}
				}
			}
		},
		[71] = {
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
						nodeId = 70,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 65,
						portId = "In"
					}
				}
			}
		},
		[72] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Nod",
				staticIdVInput = 2
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 303,
				processingTime = 3,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[73] = {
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
						nodeId = 75,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 72,
						portId = "In"
					}
				}
			}
		},
		[75] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 76,
						portId = "In"
					}
				}
			}
		},
		[76] = {
			kind = 4,
			fields = {
				delayTime = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 62,
						portId = "In"
					}
				}
			}
		},
		[78] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 5,
				cameraMovementTypeVInput = 2,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					908.17,
					117.308,
					-382.658
				},
				positionVInput = {
					909.904,
					118.605,
					-383.311
				},
				rotationVInput = {
					4.785,
					277.44,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 235,
				fStop = 10,
				cameraId = 91655235,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[79] = {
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
						nodeId = 10,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 78,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 80,
						portId = "In"
					}
				}
			}
		},
		[80] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Introduce",
				staticIdVInput = 2
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 303,
				processingTime = 1.5,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[81] = {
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
						nodeId = 11,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 82,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 135,
						portId = "In"
					}
				}
			}
		},
		[82] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTimeVInput = 20,
				cameraMovementAngleVInput = 8,
				cameraMovementTypeVInput = 2,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					908.995,
					117.308,
					-383.256
				},
				positionVInput = {
					911.926,
					119.807,
					-377.924
				},
				rotationVInput = {
					13.723,
					207.22,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 235,
				fStop = 15,
				cameraId = 91655238,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[83] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_Shakehead",
				staticIdVInput = 91311026
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020023,
				processingTime = 1.167,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[84] = {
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
						nodeId = 13,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 85,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 141,
						portId = "In"
					}
				}
			}
		},
		[85] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Praise_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91311028
			},
			fields = {
				isLooping = false,
				entityType = 2,
				processingTime = 4.667,
				templateId = 5020016,
				playAniType = 1,
				aniStateList = {
					"Praise_Start",
					"Praise_Loop",
					"Praise_End"
				}
			},
			flowIn = {
				In = 0,
				Stop = 1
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
						nodeId = 14,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 85,
						portId = "Stop"
					}
				}
			}
		},
		[87] = {
			kind = 5,
			inputs = {
				playableStateVInput = "PointTo_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91311028
			},
			fields = {
				isLooping = false,
				entityType = 2,
				processingTime = 4.667,
				templateId = 5020016,
				playAniType = 1,
				aniStateList = {
					"PointTo_Start",
					"PointTo_Loop",
					"PointTo_End"
				}
			},
			flowIn = {
				In = 0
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
						nodeId = 15,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 144,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 143,
						portId = "In"
					}
				}
			}
		},
		[90] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = -2,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				cameraMovementCenterVInput = {
					908.17,
					117.308,
					-382.658
				},
				cameraMovementVectorVInput = {
					0,
					2,
					0
				},
				positionVInput = {
					916.834,
					119.998,
					-392.742
				},
				rotationVInput = {
					346.221,
					326.681,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 556,
				fStop = 15,
				cameraId = 91655246,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[91] = {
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
						nodeId = 16,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 147,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 151,
						portId = "In"
					}
				}
			}
		},
		[93] = {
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
						nodeId = 17,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 94,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 154,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 148,
						portId = "In"
					}
				}
			}
		},
		[94] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTimeVInput = 15,
				cameraMovementAngleVInput = -10,
				cameraMovementTypeVInput = 2,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					909.93,
					117.308,
					-384.46
				},
				positionVInput = {
					913.199,
					118.881,
					-385.9
				},
				rotationVInput = {
					7.192,
					303.14,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 235,
				fStop = 15,
				cameraId = 91655255,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[95] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Think_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91311028
			},
			fields = {
				isLooping = false,
				entityType = 2,
				processingTime = 4.667,
				templateId = 5020016,
				playAniType = 1,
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
		[96] = {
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
						nodeId = 18,
						portId = "In"
					}
				}
			}
		},
		[97] = {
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
						nodeId = 20,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 155,
						portId = "In"
					}
				}
			}
		},
		[99] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_Shakehead",
				loopDurationVInput = 999,
				staticIdVInput = 91311026
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020023,
				processingTime = 1.167,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[100] = {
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
						nodeId = 21,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 105,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 158,
						portId = "In"
					}
				}
			}
		},
		[101] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Lefthand",
				loopDurationVInput = 999,
				staticIdVInput = 91311026
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020023,
				processingTime = 1.933,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[102] = {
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
						nodeId = 22,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 101,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 107,
						portId = "In"
					}
				}
			}
		},
		[105] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				cameraMovementTypeVInput = 3,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				cameraMovementCenterVInput = {
					909.93,
					117.308,
					-384.46
				},
				positionVInput = {
					910.339,
					118.745,
					-383.558
				},
				rotationVInput = {
					5.989,
					324.791,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 235,
				fStop = 15,
				cameraId = 91655260,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[106] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Disappoint_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91311028
			},
			fields = {
				isLooping = false,
				entityType = 2,
				processingTime = 4.667,
				templateId = 5020016,
				playAniType = 1,
				aniStateList = {
					"Disappoint_Start",
					"Disappoint_Loop",
					"Disappoint_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[107] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				cameraMovementTypeVInput = 3,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					909.93,
					117.308,
					-384.46
				},
				positionVInput = {
					909.111,
					118.587,
					-383.156
				},
				rotationVInput = {
					353.613,
					150.669,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 250,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 150,
				fStop = 15,
				cameraId = 91655263,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[108] = {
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
						nodeId = 23,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 111,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 109,
						portId = "In"
					}
				}
			}
		},
		[109] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -848445383,
				staticIdVInput = 91311026
			},
			flowIn = {
				In = 0
			}
		},
		[110] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					909.93,
					117.308,
					-384.46
				},
				positionVInput = {
					911.58,
					119.999,
					-376.03
				},
				rotationVInput = {
					12.52,
					193.812,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 235,
				fStop = 15,
				cameraId = 91655267,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 157,
						portId = "In"
					}
				}
			}
		},
		[111] = {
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
						nodeId = 110,
						portId = "In"
					}
				}
			}
		},
		[112] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5120159,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					915.49,
					119.56,
					-387.783
				},
				rotationVInput = {
					1.563,
					301.228,
					0.437
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -848445383
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 145,
						portId = "In"
					}
				}
			}
		},
		[113] = {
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
						nodeId = 24,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 177,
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
						nodeId = 114,
						portId = "In"
					}
				}
			}
		},
		[114] = {
			kind = 19,
			inputs = {
				maxLimitTimeVInput = 10,
				durationVInput = 8,
				staticIdVInput = 91311026,
				targetEulerAngleVInput = {
					0,
					309.81,
					0
				},
				targetPositionVInput = {
					906.744,
					117.308,
					-378.63
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							time = 0,
							value = 0
						},
						{
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							time = 1,
							value = 1
						}
					}
				}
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
		[115] = {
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
						nodeId = 119,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 118,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 125,
						portId = "In"
					}
				}
			}
		},
		[116] = {
			kind = 4,
			fields = {
				delayTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 121,
						portId = "In"
					}
				}
			}
		},
		[118] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 120,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[119] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 116,
						portId = "In"
					}
				}
			}
		},
		[120] = {
			kind = 17,
			inputs = {
				staticIdVInput = 91311028
			},
			fields = {
				entityType = 2
			}
		},
		[121] = {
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
						nodeId = 28,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 123,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 124,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 127,
						portId = "In"
					}
				}
			}
		},
		[122] = {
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
						nodeId = 29,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 126,
						portId = "In"
					}
				}
			}
		},
		[123] = {
			kind = 5,
			inputs = {
				playableStateVInput = "EnvBehav_Hide_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91311030
			},
			fields = {
				isLooping = false,
				entityType = 2,
				processingTime = 4.667,
				templateId = 5020022,
				playAniType = 1,
				aniStateList = {
					"EnvBehav_Hide_Start",
					"EnvBehav_Hide_Loop",
					"EnvBehav_Hide_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[124] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Confused_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 2
			},
			fields = {
				isLooping = false,
				entityType = 0,
				processingTime = 1.5,
				templateId = 303,
				playAniType = 1,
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
		[125] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91311030
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 120,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[126] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Shock",
				staticIdVInput = 91311028
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 4.667,
				playAniType = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 130,
						portId = "In"
					}
				}
			}
		},
		[127] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					909.93,
					117.308,
					-384.46
				},
				positionVInput = {
					912.391,
					118.874,
					-382.629
				},
				rotationVInput = {
					9.12,
					269.039,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 235,
				fStop = 15,
				cameraId = 91655300,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 159,
						portId = "In"
					}
				}
			}
		},
		[128] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91311028
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 129,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[129] = {
			kind = 17,
			fields = {
				entityType = 0
			}
		},
		[130] = {
			kind = 19,
			inputs = {
				staticIdVInput = 91311028,
				targetEulerAngleVInput = {
					0,
					177.899,
					0
				},
				targetPositionVInput = {
					912.097,
					117.308,
					-387.495
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							time = 0,
							value = 0
						},
						{
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							time = 1,
							value = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 132,
						portId = "In"
					}
				}
			}
		},
		[132] = {
			kind = 19,
			inputs = {
				staticIdVInput = 91353956,
				targetEulerAngleVInput = {
					0,
					177.899,
					0
				},
				targetPositionVInput = {
					912.875,
					117.308,
					-386.776
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							time = 0,
							value = 0
						},
						{
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							time = 1,
							value = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 156,
						portId = "In"
					}
				}
			}
		},
		[133] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				cameraMovementTypeVInput = 2,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					909.93,
					117.308,
					-384.46
				},
				positionVInput = {
					909.111,
					118.587,
					-383.156
				},
				rotationVInput = {
					353.613,
					150.669,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 300,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 150,
				fStop = 15,
				cameraId = 91655351,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[135] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91311026
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 136,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 83,
						portId = "In"
					}
				}
			}
		},
		[136] = {
			kind = 17,
			inputs = {
				staticIdVInput = 91311028
			},
			fields = {
				entityType = 2
			}
		},
		[137] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Righthand",
				staticIdVInput = 91311026
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020023,
				processingTime = 11,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[138] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91311026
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
		[139] = {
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
						nodeId = 12,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 138,
						portId = "In"
					}
				}
			}
		},
		[140] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Excited_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91353956
			},
			fields = {
				isLooping = false,
				entityType = 2,
				processingTime = 0.167,
				templateId = 5020034,
				playAniType = 1,
				aniStateList = {
					"Excited_Start",
					"Excited_Loop",
					"Excited_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[141] = {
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
						nodeId = 140,
						portId = "In"
					}
				}
			}
		},
		[143] = {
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
						nodeId = 90,
						portId = "In"
					}
				}
			}
		},
		[144] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91311028
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 146,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 87,
						portId = "In"
					}
				}
			}
		},
		[145] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5120159,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					879.277,
					149.251,
					-321.732
				},
				rotationVInput = {
					1.563,
					301.228,
					0.437
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -201371087
			},
			flowIn = {
				In = 0
			}
		},
		[146] = {
			kind = 17,
			inputs = {
				staticIdVInput = -201371087
			},
			fields = {
				entityType = 2
			}
		},
		[147] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 1,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				cameraMovementCenterVInput = {
					909.93,
					117.308,
					-384.46
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					910.215,
					118.742,
					-382.795
				},
				rotationVInput = {
					359.113,
					191.344,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 300,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 150,
				fStop = 15,
				cameraId = 91655385,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[148] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91311028
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 153,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 95,
						portId = "In"
					}
				}
			}
		},
		[151] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91311026
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 152,
						portId = "In"
					}
				}
			}
		},
		[152] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Introduce",
				staticIdVInput = 91311026
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020023,
				processingTime = 8.733,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[153] = {
			kind = 17,
			inputs = {
				staticIdVInput = 91311026
			},
			fields = {
				entityType = 2
			}
		},
		[154] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91311026,
				staticIdVInput = 91311028
			},
			flowIn = {
				In = 0
			}
		},
		[155] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91311026
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 99,
						portId = "In"
					}
				}
			}
		},
		[156] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91311028,
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[157] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					909.93,
					117.308,
					-384.46
				},
				positionVInput = {
					911.17,
					120.119,
					-375.964
				},
				rotationVInput = {
					8.223,
					194.328,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 235,
				fStop = 15,
				cameraId = 91655418,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[158] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91311028
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 106,
						portId = "In"
					}
				}
			}
		},
		[159] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				blendTimeVInput = 15,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					909.93,
					117.308,
					-384.46
				},
				positionVInput = {
					912.391,
					118.874,
					-382.629
				},
				rotationVInput = {
					11.01,
					265.086,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 235,
				fStop = 15,
				cameraId = 91655419,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[160] = {
			kind = 4,
			fields = {
				delayTime = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 128,
						portId = "In"
					}
				}
			}
		},
		[161] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[162] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 163,
						portId = "In"
					}
				}
			}
		},
		[163] = {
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
						nodeId = 164,
						portId = "In"
					}
				}
			}
		},
		[164] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 165,
						portId = "In"
					}
				}
			}
		},
		[165] = {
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
						nodeId = 166,
						portId = "In"
					}
				}
			}
		},
		[166] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						nodeId = 161,
						portId = "End"
					}
				}
			}
		},
		[167] = {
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
						nodeId = 2,
						portId = "In"
					}
				}
			}
		},
		[168] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91311028,
				targetEulerAngleVInput = {
					0,
					158.467,
					0
				},
				targetPositionVInput = {
					909.468,
					117.308,
					-382.239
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
						nodeId = 169,
						portId = "In"
					}
				}
			}
		},
		[169] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91353956,
				targetEulerAngleVInput = {
					0,
					175.913,
					0
				},
				targetPositionVInput = {
					910.291,
					117.308,
					-382.409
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
						nodeId = 170,
						portId = "In"
					}
				}
			}
		},
		[170] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91311030,
				targetEulerAngleVInput = {
					0,
					124.815,
					0
				},
				targetPositionVInput = {
					907.813,
					117.308,
					-383.482
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			}
		},
		[171] = {
			kind = 38,
			inputs = {
				autoPathfindingVInput = true,
				entityIdVInput = "91311026",
				targetEulerAngleVInput = {
					0,
					312.849,
					0
				},
				targetPositionVInput = {
					909.928,
					117.308,
					-384.456
				}
			},
			fields = {
				finishToSteer = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 61,
						portId = "1"
					}
				}
			}
		},
		[175] = {
			kind = 4,
			fields = {
				delayTime = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 176,
						portId = "In"
					}
				}
			}
		},
		[176] = {
			kind = 20,
			inputs = {
				staticIdVInput = 91311026,
				durationVInput = 1
			},
			flowIn = {
				In = 0
			}
		},
		[177] = {
			kind = 4,
			fields = {
				delayTime = 3.5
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
						nodeId = 179,
						portId = "In"
					}
				}
			}
		},
		[179] = {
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
						nodeId = 180,
						portId = "In"
					}
				}
			}
		},
		[180] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			}
		}
	}
}
