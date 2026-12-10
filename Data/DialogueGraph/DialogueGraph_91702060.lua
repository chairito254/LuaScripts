-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91702060.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91702060,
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
					applyStateConflict = true,
					pauseNearbyMonsterAI = true
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 3,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 6,
						portId = "In"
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
						nodeId = 4,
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
						nodeId = 5,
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
				openDof = false,
				focalDistance = 0,
				fStop = 4,
				cameraId = 91702070,
				sensorWidth = 360,
				squeezeFactor = 1,
				visualizeDOF = false,
				recombineQuality = 0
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
			kind = 5,
			inputs = {
				playOnEntityVInput = true,
				staticIdVInput = 91702020,
				defaultTransStateVInput = "Hug_Idle",
				playableStateVInput = "Hug_Idle"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 889992,
				processingTime = 8,
				playAniType = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 8,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 91702100,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5,
				disableCamera = true,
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
				matchAudioDuration = true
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
		[10] = {
			kind = 5,
			inputs = {
				playOnEntityVInput = true,
				staticIdVInput = 91702021,
				defaultTransStateVInput = "Behav_EatLoop",
				playableStateVInput = "Behav_EatLoop"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 889993,
				processingTime = 8,
				playAniType = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 11,
						portId = "In"
					}
				}
			}
		},
		[11] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91702101,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5,
				disableCamera = true,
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
				matchAudioDuration = true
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
		[12] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 0.8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1150.55,
					146.1,
					-485.05
				},
				rotationVInput = {
					25.31,
					227.98,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 0,
				fStop = 4,
				cameraId = 91702070,
				sensorWidth = 360,
				squeezeFactor = 1,
				visualizeDOF = false,
				recombineQuality = 0
			},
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
		[13] = {
			kind = 5,
			inputs = {
				playOnEntityVInput = true,
				staticIdVInput = 91702022,
				defaultTransStateVInput = "Home_Play_SitLoop",
				playableStateVInput = "LookBack"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 889994,
				processingTime = 8,
				playAniType = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 14,
						portId = "In"
					}
				}
			}
		},
		[14] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91702102,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5,
				disableCamera = true,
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
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 3,
						portId = "In"
					}
				}
			}
		}
	}
}
