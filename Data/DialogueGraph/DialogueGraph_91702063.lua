-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91702063.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91702063,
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
					pauseNearbyMonsterAI = true,
					enhanceAmbientIntensity = true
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
						nodeId = 11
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
				fovVInput = 50,
				blendTimeVInput = 0.8,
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
				focalDistance = 0,
				fStop = 4,
				cameraId = 91702073,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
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
				playOnEntityVInput = true,
				staticIdVInput = 91702020,
				defaultTransStateVInput = "Hug_Idle",
				playableStateVInput = "Hug_Idle"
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
				dialogueIdVInput = 91702108,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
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
				disableCamera = true,
				chatType = 3,
				blackScreenPlayType = 0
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
		[11] = {
			kind = 5,
			inputs = {
				playOnEntityVInput = true,
				staticIdVInput = 91702020,
				defaultTransStateVInput = "Hug_Idle",
				playableStateVInput = "Hug_Idle"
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
						nodeId = 12
					}
				}
			}
		},
		[12] = {
			kind = 5,
			inputs = {
				playOnEntityVInput = true,
				staticIdVInput = 91702021,
				defaultTransStateVInput = "Behav_EatLoop",
				playableStateVInput = "Behav_EatLoop"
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
			kind = 5,
			inputs = {
				playOnEntityVInput = true,
				staticIdVInput = 91702022,
				defaultTransStateVInput = "Home_Play_SitLoop",
				playableStateVInput = "LookBack"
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
						nodeId = 14
					}
				}
			}
		},
		[14] = {
			kind = 5,
			inputs = {
				playOnEntityVInput = true,
				staticIdVInput = 91702023,
				defaultTransStateVInput = "Idle",
				playableStateVInput = "Behav_Happy"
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
