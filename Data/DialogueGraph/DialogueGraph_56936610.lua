-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_56936610.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 56936610,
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
					hideInteractionSign = false,
					showHud = true,
					hideAllUI = true,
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
						nodeId = 0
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
						nodeId = 4
					}
				}
			}
		},
		{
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
						nodeId = 5
					}
				}
			}
		},
		{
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
						portId = "In",
						nodeId = 8
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 6
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 63
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 7
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 64
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 65
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 67
					}
				},
				["7"] = {
					{
						portId = "In",
						nodeId = 69
					}
				},
				["8"] = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 32,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1597.313,
					28.639,
					1550.901
				},
				rotationVInput = {
					0.544,
					332.787,
					0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 213,
				fStop = 32,
				cameraId = 71963148,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 490
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 14,
			inputs = {
				targetEulerAngleVInput = {
					0,
					201.035,
					0
				},
				targetPositionVInput = {
					-1598.408,
					27.479,
					1553.23
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 73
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
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901019,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				anim = "Talk",
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 4,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				animCfg = {
					[1] = "Talk",
					[2] = {
						[1] = false,
						[2] = 3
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
						nodeId = 9
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 22
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 49
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 62
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3901020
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
		{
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
						nodeId = 11
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 20
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901024,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 1,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 12
					}
				}
			}
		},
		{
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
						nodeId = 13
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 18
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901025,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 1,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 14
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901026,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 1,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						portId = "0",
						nodeId = 15
					}
				}
			}
		},
		{
			kind = 30,
			fields = {
				portCount = 5,
				executeOnce = false
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0,
				["4"] = 0,
				["3"] = 0,
				["2"] = 0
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
		{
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
						nodeId = 8
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 17
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 32,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1597.313,
					28.639,
					1550.901
				},
				rotationVInput = {
					0.544,
					332.787,
					0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 213,
				fStop = 32,
				cameraId = 91126035,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 490
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1597.495,
					28.925,
					1550.654
				},
				rotationVInput = {
					2.327,
					341.264,
					-0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 10000,
				fStop = 2,
				cameraId = 71966563,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 19
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 35,
				blendTimeVInput = 15,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1597.495,
					28.925,
					1550.654
				},
				rotationVInput = {
					3.702,
					334.044,
					-0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 279,
				fStop = 25,
				cameraId = 71966563,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 470
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1578.913,
					32.67,
					1572.849
				},
				rotationVInput = {
					0.723,
					339.66,
					0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 4,
				cameraId = 71966563,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 21
					}
				}
			}
		},
		{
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
					-1576.364,
					32.67,
					1573.794
				},
				rotationVInput = {
					0.723,
					339.66,
					0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 10000,
				fStop = 2,
				cameraId = 71966563,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 421
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3901021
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
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901027,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 3,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.25,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 24
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 34
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 42
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3901028
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 25
					}
				}
			}
		},
		{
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
						nodeId = 26
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 28
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1597.142,
					29.287,
					1551.463
				},
				rotationVInput = {
					13.443,
					312.043,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 4,
				cameraId = 71968332,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 27
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 25,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1597.537,
					29.16,
					1551.819
				},
				rotationVInput = {
					13.443,
					312.043,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 18,
				cameraId = 71968332,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 29
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901031,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 29
					}
				}
			}
		},
		{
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
						nodeId = 30
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 32
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1607.561,
					25.459,
					1560.282
				},
				rotationVInput = {
					11.495,
					316.626,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 4,
				cameraId = 71968332,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 31
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 25,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1607.423,
					25.414,
					1560.4
				},
				rotationVInput = {
					11.495,
					316.626,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 240,
				fStop = 22,
				cameraId = 71968332,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 103
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901032,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 33
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901033,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						portId = "1",
						nodeId = 15
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3901029
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 35
					}
				}
			}
		},
		{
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
						nodeId = 40
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 36
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901035,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 37
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901036,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 38
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901037,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 39
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901038,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						portId = "2",
						nodeId = 15
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1650.85,
					26.606,
					1553.861
				},
				rotationVInput = {
					9.317,
					301.249,
					-0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 4,
				cameraId = 71969215,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 41
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendFuncVInput = "Linear",
				blendTimeVInput = 15,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1650.466,
					26.606,
					1554.494
				},
				rotationVInput = {
					9.317,
					301.249,
					-0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 900,
				fStop = 32,
				cameraId = 71969215,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 85
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3901030
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 43
					}
				}
			}
		},
		{
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["1"] = {
					{
						portId = "In",
						nodeId = 44
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901039,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
		{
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
						nodeId = 46
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 47
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1614.099,
					33.679,
					1576.87
				},
				rotationVInput = {
					1.181,
					342.571,
					-0.002
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 1031,
				fStop = 9,
				cameraId = 71969215,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901040,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 48
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901041,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						portId = "3",
						nodeId = 15
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3901022
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 50
					}
				}
			}
		},
		{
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
						nodeId = 51
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 52
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 50,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1598.199,
					28.81,
					1552.236
				},
				rotationVInput = {
					1.911,
					344.971,
					359.822
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 96,
				fStop = 32,
				cameraId = 72028913,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901043,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 53
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901044,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 10,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 54
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901045,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 55
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901046,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 56
					}
				}
			}
		},
		{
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
						nodeId = 57
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 59
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1559.421,
					28.823,
					1601.596
				},
				rotationVInput = {
					355.796,
					286.582,
					-0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 78,
				fStop = 13.86,
				cameraId = 72028913,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 58
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 31,
				blendTimeVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1559.332,
					36.868,
					1599.822
				},
				rotationVInput = {
					355.796,
					286.582,
					-0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 675,
				fStop = 26,
				cameraId = 72028913,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 394
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901047,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 60
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901048,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						nodeId = 61
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3901049,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				skipTime = 0,
				portCount = 1,
				activePanelAnim = false,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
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
						portId = "4",
						nodeId = 15
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3901023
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
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetPositionVInput = {
					-1598.557,
					27.368,
					1552.309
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
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Talk",
				loopDurationVInput = 3,
				fadeDurationVInput = 3
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 74
				}
			},
			fields = {
				entityType = 2,
				templateId = 400118,
				processingTime = 6.283,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 15,
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 76
				},
				lookAtEntityIdVInput = {
					portId = "EntityID",
					nodeId = 75
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 66
					}
				}
			}
		},
		{
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 75
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 400072,
				positionVInput = {
					-1653.635,
					24.936,
					1557.607
				},
				rotationVInput = {
					0,
					224.8,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -302468400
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
		{
			kind = 5,
			inputs = {
				staticIdVInput = -302468400,
				playableStateVInput = "Behav_MakeLove",
				loopDurationVInput = 3,
				fadeDurationVInput = 3
			},
			fields = {
				entityType = 2,
				templateId = 400072,
				processingTime = 4.15,
				playAniType = 1,
				isLooping = true
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 400229,
				positionVInput = {
					-1654.726,
					25.179,
					1556.507
				},
				rotationVInput = {
					0,
					94.324,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1231786833
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 70
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = -1231786833,
				playableStateVInput = "Behav_Love",
				loopDurationVInput = 3,
				fadeDurationVInput = 3
			},
			fields = {
				entityType = 2,
				templateId = 400229,
				processingTime = 2.633,
				playAniType = 1,
				isLooping = true
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 201388,
				positionVInput = {
					-1616.893,
					32.741,
					1585.198
				},
				rotationVInput = {
					0,
					138.54,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1212400210
			},
			flowIn = {
				In = 0
			}
		},
		[73] = {
			kind = 9,
			inputs = {
				staticIdVInput = 56841656
			},
			fields = {
				entityType = 2
			}
		},
		[74] = {
			kind = 9,
			inputs = {
				staticIdVInput = 56841656
			},
			fields = {
				entityType = 2
			}
		},
		[75] = {
			kind = 9,
			inputs = {
				staticIdVInput = 56841656
			},
			fields = {
				entityType = 2
			}
		},
		[76] = {
			kind = 9,
			fields = {
				entityType = 0
			}
		}
	},
	cyclicNodeGroups = {
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		1,
		1,
		1,
		1,
		1,
		1,
		1,
		1,
		1,
		nil,
		nil,
		nil,
		nil,
		nil,
		1,
		1,
		1,
		1,
		nil,
		nil,
		1,
		1,
		nil,
		nil,
		1,
		1,
		1,
		1,
		1,
		1,
		1,
		1,
		nil,
		nil,
		1,
		1,
		1,
		1,
		nil,
		1,
		1,
		1,
		1,
		nil,
		1,
		1,
		1,
		1,
		1,
		nil,
		nil,
		1,
		1,
		1
	}
}
