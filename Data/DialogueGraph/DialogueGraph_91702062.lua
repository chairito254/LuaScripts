-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91702062.lua

return {
	dialogueId = 91702062,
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
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
					pauseNearbyMonsterAI = true,
					enhanceAmbientIntensity = true,
					exitCatchMode = true,
					resetAllActions = true,
					blockEvent = true,
					modeType = 2,
					blockCameraZoom = true,
					hideTopLogo = false,
					hideMarkShare = true,
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					disableSpaceFollow = true,
					applyStateConflict = true
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						portId = "In",
						nodeId = 3
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 20
					}
				}
			}
		},
		{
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
						portId = "In",
						nodeId = 4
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
						nodeId = 5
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
		[8] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 0.8,
				fovVInput = 50,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1157.22,
					146.2,
					-472.8
				},
				rotationVInput = {
					21.3,
					180,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = false,
				focalDistance = 0,
				fStop = 4,
				cameraId = 91702072,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 9
					}
				}
			}
		},
		[9] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Hug_Idle",
				playableStateVInput = "Hug_Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91702020
			},
			fields = {
				templateId = 889992,
				processingTime = 8,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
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
				dialogueIdVInput = 91702104,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91702020,
				npcId = 889992,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = true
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
		[12] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Behav_EatLoop",
				playableStateVInput = "Behav_EatLoop",
				playOnEntityVInput = true,
				staticIdVInput = 91702021
			},
			fields = {
				templateId = 889993,
				processingTime = 8,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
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
		[13] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91702105,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91702022,
				npcId = 889994,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = true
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
				}
			}
		},
		[15] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Home_Play_SitLoop",
				playableStateVInput = "LookBack",
				playOnEntityVInput = true,
				staticIdVInput = 91702022
			},
			fields = {
				templateId = 889994,
				processingTime = 8,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 16
					}
				}
			}
		},
		[16] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91702106,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91702021,
				npcId = 889993,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 18
					}
				}
			}
		},
		[18] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Idle",
				playableStateVInput = "Behav_Happy",
				playOnEntityVInput = true,
				staticIdVInput = 91702023
			},
			fields = {
				templateId = 889995,
				processingTime = 8,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 19
					}
				}
			}
		},
		[19] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91702107,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91702023,
				npcId = 889995,
				matchAudioDuration = true,
				duration = 6,
				disableCamera = true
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
				}
			}
		},
		[20] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Hug_Idle",
				playableStateVInput = "Hug_Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91702020
			},
			fields = {
				templateId = 889992,
				processingTime = 8,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 21
					}
				}
			}
		},
		[21] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Behav_EatLoop",
				playableStateVInput = "Behav_EatLoop",
				playOnEntityVInput = true,
				staticIdVInput = 91702021
			},
			fields = {
				templateId = 889993,
				processingTime = 8,
				playAniType = 1,
				isLooping = false,
				entityType = 2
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
		[22] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Home_Play_SitLoop",
				playableStateVInput = "LookBack",
				playOnEntityVInput = true,
				staticIdVInput = 91702022
			},
			fields = {
				templateId = 889994,
				processingTime = 8,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 23
					}
				}
			}
		},
		[23] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Idle",
				playableStateVInput = "Behav_Happy",
				playOnEntityVInput = true,
				staticIdVInput = 91702023
			},
			fields = {
				templateId = 889995,
				processingTime = 8,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 8
					}
				}
			}
		}
	}
}
