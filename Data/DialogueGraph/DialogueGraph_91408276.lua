-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91408276.lua

return {
	dialogueId = 91408276,
	schema = 1,
	startNodeId = 20,
	nodes = {
		[3] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6604077,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 2,
				anim = "Behav_CryEnd",
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 7.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcStaticId = -762807964,
				animInName = "UI_Ani_Dialogue_Show",
				animCfg = {
					[1] = "Behav_CryEnd",
					[2] = {
						[1] = true,
						[2] = 0
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 4
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 16
					}
				}
			}
		},
		[4] = {
			kind = 7,
			fields = {
				dialogueId = 6604078
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 39
					}
				}
			}
		},
		[5] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6604080,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 9.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -762807964,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		[6] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6604081,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 2,
				portCount = 1,
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 4.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -762807964,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 45
					}
				}
			}
		},
		[7] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6604082,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 8.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -762807964,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 47
					}
				}
			}
		},
		[8] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6604083,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 1,
				portCount = 1,
				activePanelAnim = false,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -512518645,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 49
					}
				}
			}
		},
		[9] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6604084,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				anim = "IdleSpecial",
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 9.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcStaticId = -762807964,
				animInName = "UI_Ani_Dialogue_Show",
				animCfg = {
					[1] = "IdleSpecial",
					[2] = {
						[1] = true,
						[2] = 0
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 52
					}
				}
			}
		},
		[10] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6604085,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 11.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -762807964,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 57
					}
				}
			}
		},
		[11] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6604086,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 5.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -762807964,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 17
					}
				}
			}
		},
		[12] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604087,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				anim = "IdleSpecial",
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 6.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcStaticId = -762807964,
				animInName = "UI_Ani_Dialogue_Show",
				animCfg = {
					[1] = "IdleSpecial",
					[2] = {
						[1] = true,
						[2] = 0
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 64
					}
				}
			}
		},
		[13] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604088,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 5.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -762807964,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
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
				}
			}
		},
		[14] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604089,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 7.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -512518645,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 113
					}
				}
			}
		},
		[16] = {
			kind = 7,
			fields = {
				dialogueId = 6604079
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 39
					}
				}
			}
		},
		[17] = {
			kind = 27,
			fields = {
				uid = 193,
				param = {
					openType = 1,
					piecesId = 913218
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				CloseOut = {
					{
						portId = "In",
						nodeId = 62
					}
				}
			}
		},
		[18] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[19] = {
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
						nodeId = 18
					}
				}
			}
		},
		[20] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 24
					}
				}
			}
		},
		[21] = {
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
						nodeId = 123
					}
				}
			}
		},
		[22] = {
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					blockCameraZoom = true,
					hideTopLogo = true,
					toplogoComList = {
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
						bubble = true,
						alert = true,
						battleRoom = true,
						actionState = true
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
						nodeId = 19
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 21
					}
				}
			}
		},
		[23] = {
			kind = 2,
			fields = {
				portCount = 9
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "0",
						nodeId = 25
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 27
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 28
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 29
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 30
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 125
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 33
					}
				},
				["7"] = {
					{
						portId = "In",
						nodeId = 89
					}
				},
				["8"] = {
					{
						portId = "In",
						nodeId = 35
					}
				}
			}
		},
		[24] = {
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
						nodeId = 22
					}
				}
			}
		},
		[25] = {
			kind = 35,
			fields = {
				maxAwaitTime = -1,
				portCount = 2
			},
			flowIn = {
				["0"] = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 126
					}
				}
			}
		},
		[26] = {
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
						nodeId = 34
					}
				}
			}
		},
		[27] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 11066400,
				positionVInput = {
					917.24,
					96.67,
					-714.73
				},
				rotationVInput = {
					0,
					6.867,
					0
				}
			},
			fields = {
				entityId = -762807964,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[28] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020016,
				positionVInput = {
					921.29,
					96.67,
					-701.89
				},
				rotationVInput = {
					0,
					215.051,
					0
				}
			},
			fields = {
				entityId = -512518645,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[29] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020022,
				positionVInput = {
					917.84,
					96.67,
					-701.83
				},
				rotationVInput = {
					0,
					186.867,
					0
				}
			},
			fields = {
				entityId = -2093810250,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[30] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120101,
				positionVInput = {
					922.28,
					96.67,
					-702.5
				},
				rotationVInput = {
					0,
					247.061,
					0
				}
			},
			fields = {
				entityId = -1979591605,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[33] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020062,
				positionVInput = {
					927.876,
					92.689,
					-680.406
				}
			},
			fields = {
				entityId = -291742587,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[34] = {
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
						portId = "In",
						nodeId = 3
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 36
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 69
					}
				}
			}
		},
		[35] = {
			kind = 3,
			inputs = {
				fovVInput = 28,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.088,
					97.699,
					-699.062
				},
				rotationVInput = {
					1.15,
					193.49,
					0
				}
			},
			fields = {
				cameraId = 91657249,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 136,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 15.04
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 38
					}
				}
			}
		},
		[36] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -762807964
						},
						watchers = {
							{
								staticId = 2
							},
							{
								staticId = -512518645
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[38] = {
			kind = 3,
			inputs = {
				fovVInput = 28,
				blendTimeVInput = 3,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.088,
					97.699,
					-699.062
				},
				rotationVInput = {
					1.15,
					193.49,
					0
				}
			},
			fields = {
				cameraId = 91657281,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 136,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 15.04
			},
			flowIn = {
				In = 0
			}
		},
		[39] = {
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
						portId = "In",
						nodeId = 5
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 90
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 43
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 40
					}
				}
			}
		},
		[40] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					923.5,
					112,
					-707
				},
				rotationVInput = {
					77.349,
					266.2,
					0
				}
			},
			fields = {
				cameraId = 91657299,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 143,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 18.79
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 92
					}
				}
			}
		},
		[43] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Crossingarms_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 2
			},
			fields = {
				processingTime = 1.5,
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				templateId = 301,
				aniStateList = {
					"Talk_Crossingarms_Start",
					"Talk_Crossingarms_Loop",
					"Talk_Crossingarms_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[45] = {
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
						portId = "In",
						nodeId = 7
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 79
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 83
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 88
					}
				}
			}
		},
		[46] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.34,
					97.055,
					-703.723
				},
				rotationVInput = {
					359.828,
					351.406,
					0
				}
			},
			fields = {
				cameraId = 91657326,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 152,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 13.87
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 94
					}
				}
			}
		},
		[47] = {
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
						nodeId = 8
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 78
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 46
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 85
					}
				}
			}
		},
		[49] = {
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
						portId = "In",
						nodeId = 9
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 80
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 50
					}
				}
			}
		},
		[50] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					923.733,
					97.467,
					-700.243
				},
				rotationVInput = {
					0.516,
					220.943,
					0
				}
			},
			fields = {
				cameraId = 91657371,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 105,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 145,
				fStop = 12.86
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 51
					}
				}
			}
		},
		[51] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 12,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					922.413,
					97.887,
					-700.792
				},
				rotationVInput = {
					1.547,
					212.864,
					0
				}
			},
			fields = {
				cameraId = 91657443,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 105,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 145,
				fStop = 13.53
			},
			flowIn = {
				In = 0
			}
		},
		[52] = {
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
						nodeId = 10
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 55
					}
				}
			}
		},
		[55] = {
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
					921.9,
					97.954,
					-701.192
				},
				rotationVInput = {
					357.765,
					209.4,
					-0.001
				}
			},
			fields = {
				cameraId = 91657467,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 105,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 145,
				fStop = 13.53
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 56
					}
				}
			}
		},
		[56] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.9,
					97.954,
					-701.192
				},
				rotationVInput = {
					357.765,
					208.2,
					-0.001
				}
			},
			fields = {
				cameraId = 91657474,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 105,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 145,
				fStop = 13.53
			},
			flowIn = {
				In = 0
			}
		},
		[57] = {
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
						portId = "In",
						nodeId = 11
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 59
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 81
					}
				}
			}
		},
		[59] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.9,
					97.954,
					-701.192
				},
				rotationVInput = {
					357.765,
					208,
					-0.001
				}
			},
			fields = {
				cameraId = 91657479,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 105,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 145,
				fStop = 13.53
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 60
					}
				}
			}
		},
		[60] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.9,
					97.954,
					-701.192
				},
				rotationVInput = {
					357.765,
					207.8,
					-0.001
				}
			},
			fields = {
				cameraId = 91657481,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 105,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 145,
				fStop = 13.53
			},
			flowIn = {
				In = 0
			}
		},
		[61] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					920.055,
					99.066,
					-712.787
				},
				rotationVInput = {
					2.922,
					226.719,
					0
				}
			},
			fields = {
				cameraId = 91657487,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 136,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 12.95
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 103
					}
				}
			}
		},
		[62] = {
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
						nodeId = 12
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 61
					}
				}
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
						portId = "In",
						nodeId = 13
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 67
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 109
					}
				}
			}
		},
		[67] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.124,
					97.68,
					-699.219
				},
				rotationVInput = {
					0,
					194.92,
					-0.001
				}
			},
			fields = {
				cameraId = 91657512,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 136,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 12.95
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 68
					}
				}
			}
		},
		[68] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.124,
					97.66,
					-699.219
				},
				rotationVInput = {
					0,
					194.92,
					-0.001
				}
			},
			fields = {
				cameraId = 91657513,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 136,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 12.95
			},
			flowIn = {
				In = 0
			}
		},
		[69] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Emotion_Think02"
			},
			fields = {
				processingTime = 4,
				playAniType = 1,
				isLooping = true,
				entityType = 0,
				templateId = 301
			},
			flowIn = {
				In = 0
			}
		},
		[71] = {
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
						nodeId = 6
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 72
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 74
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 124
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 93
					}
				}
			}
		},
		[72] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_Parmon_10361_Skill_Ex_2.prefab",
				postionVInput = {
					918.125,
					96.3,
					-706.941
				},
				rotationVInput = {
					0,
					90,
					0
				}
			},
			fields = {
				playOne = false
			},
			flowIn = {
				In = 0
			}
		},
		[74] = {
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
						nodeId = 116
					}
				}
			}
		},
		[76] = {
			kind = 91,
			inputs = {
				durationVInput = 2,
				presetNameVInput = "PM_Eff_Env_LVWater_Heartfire_Glow",
				playTypeVInput = 1,
				loopCountVInput = 999
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 77
				}
			},
			flowIn = {
				In = 0
			}
		},
		[77] = {
			kind = 17,
			inputs = {
				staticIdVInput = -291742587
			},
			fields = {
				entityType = 2
			}
		},
		[78] = {
			kind = 14,
			inputs = {
				staticIdVInput = -291742587,
				targetPositionVInput = {
					920.78,
					96.686,
					-702.49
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
		[79] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.888,
					98.38,
					-710.779
				},
				rotationVInput = {
					357.937,
					234.35,
					0
				}
			},
			fields = {
				cameraId = 91657951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 176,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 15.82
			},
			flowIn = {
				In = 0
			}
		},
		[80] = {
			kind = 5,
			inputs = {
				staticIdVInput = -512518645,
				playableStateVInput = "Squat_End"
			},
			fields = {
				processingTime = 2.7,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 86
					}
				}
			}
		},
		[81] = {
			kind = 14,
			inputs = {
				staticIdVInput = -291742587
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			}
		},
		[83] = {
			kind = 85,
			fields = {
				entitys = {
					{
						staticId = -512518645
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[84] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -762807964
						},
						watchers = {
							{
								staticId = -512518645
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[85] = {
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
						nodeId = 84
					}
				}
			}
		},
		[86] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Think_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = -512518645
			},
			fields = {
				processingTime = 2.167,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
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
		[88] = {
			kind = 5,
			inputs = {
				staticIdVInput = -512518645,
				playableStateVInput = "Squat_Idle"
			},
			fields = {
				processingTime = 10.167,
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 5020016
			},
			flowIn = {
				In = 0
			}
		},
		[89] = {
			kind = 5,
			inputs = {
				staticIdVInput = -762807964,
				playableStateVInput = "Behav_CryLoop"
			},
			fields = {
				processingTime = 5.667,
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 5020032
			},
			flowIn = {
				In = 0
			}
		},
		[90] = {
			kind = 14,
			inputs = {
				staticIdVInput = -762807964,
				targetEulerAngleVInput = {
					0,
					7.4,
					0
				},
				targetPositionVInput = {
					919.6,
					96.67,
					-709.28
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
		[92] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					923.5,
					112,
					-707
				},
				rotationVInput = {
					77.349,
					266.2,
					351.71
				}
			},
			fields = {
				cameraId = 91665315,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 143,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 18.79
			},
			flowIn = {
				In = 0
			}
		},
		[93] = {
			kind = 14,
			inputs = {
				staticIdVInput = -762807964,
				targetEulerAngleVInput = {
					0,
					6.867,
					0
				},
				targetPositionVInput = {
					917.24,
					96.67,
					-714.73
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
		[94] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 2,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.34,
					97.055,
					-703.723
				},
				rotationVInput = {
					359.828,
					351.406,
					0
				}
			},
			fields = {
				cameraId = 91665330,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 152,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 13.87
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 95
					}
				}
			}
		},
		[95] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					920.699,
					97.01,
					-703.417
				},
				rotationVInput = {
					353.64,
					20.902,
					0
				}
			},
			fields = {
				cameraId = 91665333,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 120,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 16.65
			},
			flowIn = {
				In = 0
			}
		},
		[96] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604103,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				anim = "IdleSpecial",
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 6.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcStaticId = -762807964,
				animInName = "UI_Ani_Dialogue_Show",
				animCfg = {
					[1] = "IdleSpecial",
					[2] = {
						[1] = true,
						[2] = 0
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 97
					}
				}
			}
		},
		[97] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604104,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = 5020032,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -762807964,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 144
					}
				}
			}
		},
		[98] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604105,
				fadeOutTimeVInput = 0,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 5,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -512518645,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "End",
						nodeId = 135
					}
				}
			}
		},
		[103] = {
			kind = 3,
			inputs = {
				fovVInput = 50,
				blendTimeVInput = 1.4,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					920.055,
					99.066,
					-712.787
				},
				rotationVInput = {
					2.922,
					226.719,
					0
				}
			},
			fields = {
				cameraId = 91686691,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 136,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 12.95
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 104
					}
				}
			}
		},
		[104] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					915.825,
					98.821,
					-710.892
				},
				rotationVInput = {
					1.203,
					160.887,
					0
				}
			},
			fields = {
				cameraId = 91686706,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 52,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 7.1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 105
					}
				}
			}
		},
		[105] = {
			kind = 3,
			inputs = {
				fovVInput = 50,
				blendTimeVInput = 1.4,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					915.825,
					98.821,
					-710.892
				},
				rotationVInput = {
					1.203,
					160.887,
					0
				}
			},
			fields = {
				cameraId = 91686763,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 52,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 7.1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 106
					}
				}
			}
		},
		[106] = {
			kind = 3,
			inputs = {
				fovVInput = 50,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					918.483,
					98.81,
					-711.649
				},
				rotationVInput = {
					3.438,
					199.217,
					0
				}
			},
			fields = {
				cameraId = 91686764,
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
		[107] = {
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
						portId = "In",
						nodeId = 14
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 110
					}
				}
			}
		},
		[109] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					191.102,
					0
				},
				targetPositionVInput = {
					919.867,
					96.674,
					-701.224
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
						portId = "In",
						nodeId = 111
					}
				}
			}
		},
		[110] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					922.145,
					97.787,
					-703.333
				},
				rotationVInput = {
					6.532,
					322.976,
					0
				}
			},
			fields = {
				cameraId = 91686796,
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
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 117
					}
				}
			}
		},
		[111] = {
			kind = 26,
			inputs = {
				staticIdVInput = -512518645,
				targetEulerAngleVInput = {
					0,
					277.944,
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
						nodeId = 112
					}
				}
			}
		},
		[112] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = 2
						},
						watchers = {
							{
								staticId = -512518645
							}
						}
					},
					{
						lookAt = {
							staticId = -512518645
						},
						watchers = {
							{
								staticId = 2
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[113] = {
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
						nodeId = 96
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 114
					}
				}
			}
		},
		[114] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.888,
					98.38,
					-710.779
				},
				rotationVInput = {
					357.937,
					234.35,
					0
				}
			},
			fields = {
				cameraId = 91686819,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 176,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 15.82
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 115
					}
				}
			}
		},
		[115] = {
			kind = 3,
			inputs = {
				fovVInput = 27,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					921.888,
					98.38,
					-710.779
				},
				rotationVInput = {
					357.937,
					234.35,
					0
				}
			},
			fields = {
				cameraId = 91686825,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 176,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 15.82
			},
			flowIn = {
				In = 0
			}
		},
		[116] = {
			kind = 14,
			inputs = {
				staticIdVInput = -291742587,
				targetPositionVInput = {
					918.125,
					96.971,
					-706.941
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
						portId = "In",
						nodeId = 76
					}
				}
			}
		},
		[117] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 5.7,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					922.145,
					97.787,
					-703.333
				},
				rotationVInput = {
					6.704,
					320.742,
					0
				}
			},
			fields = {
				cameraId = 91716248,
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
		[123] = {
			kind = 58,
			inputs = {
				waitPlayerIdleVInput = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 23
					}
				}
			}
		},
		[124] = {
			kind = 3,
			inputs = {
				fovVInput = 39,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					917.414,
					97.611,
					-705.995
				},
				rotationVInput = {
					23.37,
					144.729,
					0
				}
			},
			fields = {
				cameraId = 91725460,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 365,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 15.32
			},
			flowIn = {
				In = 0
			}
		},
		[125] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					919.62,
					96.554,
					-701.54
				},
				rotationVInput = {
					0,
					207.004,
					0
				}
			},
			fields = {
				entityId = -1822188213,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[126] = {
			kind = 4,
			fields = {
				delayTime = 0.2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 26
					}
				}
			}
		},
		[135] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[143] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[144] = {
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
						nodeId = 98
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 147
					}
				}
			}
		},
		[147] = {
			kind = 4,
			fields = {
				delayTime = 0.34
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 143
					}
				}
			}
		}
	}
}
