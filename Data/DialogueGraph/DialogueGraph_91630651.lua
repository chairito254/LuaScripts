-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91630651.lua

return {
	startNodeId = 7,
	dialogueId = 91630651,
	schema = 1,
	nodes = {
		[7] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						nodeId = 22,
						portId = "In"
					}
				}
			}
		},
		[13] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 2610029,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 5.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
		[14] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 2610030,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 9.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
		[15] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 2610031,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 8.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
		[17] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 2610033,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 2,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 4.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
		[18] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 39,
						portId = "In"
					}
				}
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
						nodeId = 42,
						portId = "In"
					}
				}
			}
		},
		[20] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[21] = {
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
						nodeId = 44,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 23,
						portId = "In"
					}
				}
			}
		},
		[22] = {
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
					hideUIWhiteList = {
						[194] = true
					},
					toplogoComList = {
						quest = true,
						teamSpeech = true,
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
						vlog = true,
						actionState = true,
						battleRoom = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 19,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 21,
						portId = "In"
					}
				}
			}
		},
		[23] = {
			kind = 24,
			inputs = {
				switchToPlayerVInput = true
			},
			flowIn = {
				In = 0
			}
		},
		[25] = {
			kind = 25,
			fields = {
				condition = {
					"GOTO_POSITION",
					91627065,
					nil,
					">=",
					1
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 92,
						portId = "1"
					}
				},
				True = {
					{
						nodeId = 65,
						portId = "In"
					}
				}
			}
		},
		[26] = {
			kind = 83,
			fields = {
				isFreeConfigCluePosition = true,
				portCount = 4,
				observeId = 14,
				cluePositions = {
					{
						-1000,
						700,
						0
					},
					{
						600,
						300,
						0
					},
					{
						-300,
						0,
						0
					},
					{
						200,
						-200,
						0
					}
				}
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
						nodeId = 14,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 15,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 75,
						portId = "In"
					}
				},
				ErrorOut = {
					{
						nodeId = 75,
						portId = "In"
					}
				}
			}
		},
		[27] = {
			kind = 48,
			flowIn = {
				In = 1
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
		[32] = {
			kind = 21,
			inputs = {
				blendTimeVInput = 1.6
			},
			fields = {
				disableAllCameras = true
			},
			flowIn = {
				In = 0
			}
		},
		[35] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 24,
				cameraMovementFuncVInput = 1,
				cameraMovementExpVInput = 0,
				blendFuncVInput = "Cubic",
				blendExponentVInput = 0,
				fovVInput = 50,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					1,
					-0.5,
					-1
				},
				positionVInput = {
					627,
					105.2,
					184
				},
				rotationVInput = {
					350,
					147.4,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91664837,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 36,
						portId = "In"
					}
				}
			}
		},
		[36] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 24,
				cameraMovementFuncVInput = 1,
				cameraMovementExpVInput = 0,
				blendExponentVInput = 0,
				blendTimeVInput = 20,
				fovVInput = 52,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					1,
					-0.5,
					-1
				},
				positionVInput = {
					627,
					104.55,
					184
				},
				rotationVInput = {
					347.7,
					141.4,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91664839,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[38] = {
			kind = 2,
			fields = {
				portCount = 6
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
						nodeId = 80,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 25,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 82,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 73,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 72,
						portId = "In"
					}
				}
			}
		},
		[39] = {
			kind = 11,
			fields = {
				modeInfo = {
					hideInteractionSign = true,
					showHud = true,
					blockCameraZoom = true,
					hideAllUI = true,
					disableSpaceFollow = true,
					applyStateConflict = true,
					pauseNearbyMonsterAI = true,
					enhanceAmbientIntensity = true,
					exitCatchMode = true,
					resetAllActions = true,
					blockEvent = true,
					modeType = 2,
					hideTopLogo = true,
					hideMarkShare = true,
					toplogoComList = {
						quest = false,
						teamSpeech = true,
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
						vlog = true,
						actionState = true,
						battleRoom = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 40,
						portId = "In"
					}
				}
			}
		},
		[40] = {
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
						nodeId = 19,
						portId = "In"
					}
				}
			}
		},
		[42] = {
			kind = 4,
			fields = {
				delayTime = 5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 20,
						portId = "End"
					}
				}
			}
		},
		[44] = {
			kind = 22,
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						nodeId = 45,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 62,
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
			},
			flowOut = {
				Out = {
					{
						nodeId = 78,
						portId = "In"
					}
				}
			}
		},
		[50] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 24,
				cameraMovementFuncVInput = 1,
				cameraMovementExpVInput = 0,
				blendFuncVInput = "Cubic",
				blendExponentVInput = 0,
				fovVInput = 50,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					1,
					-0.5,
					-1
				},
				positionVInput = {
					637,
					108,
					68
				},
				rotationVInput = {
					349.9,
					31.3,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91666631,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 51,
						portId = "In"
					}
				}
			}
		},
		[51] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 24,
				cameraMovementFuncVInput = 1,
				cameraMovementExpVInput = 0,
				blendExponentVInput = 0,
				blendTimeVInput = 20,
				fovVInput = 52,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					1,
					-0.5,
					-1
				},
				positionVInput = {
					634,
					108.5,
					68
				},
				rotationVInput = {
					346.3,
					47.5,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91666632,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[62] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				defaultTransStateVInput = "Emotion_Think_Loop",
				playableStateVInput = "Emotion_Think_Start",
				loopDurationVInput = 99
			},
			fields = {
				templateId = 401,
				processingTime = 2.033,
				playAniType = 1,
				isLooping = false,
				entityType = 0
			},
			flowIn = {
				In = 0
			}
		},
		[63] = {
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
						nodeId = 64,
						portId = "In"
					}
				}
			}
		},
		[64] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					53.1,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		[65] = {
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
						nodeId = 50,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 63,
						portId = "0"
					}
				}
			}
		},
		[66] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					127.98,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		[67] = {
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
						nodeId = 66,
						portId = "In"
					}
				}
			}
		},
		[68] = {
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
						nodeId = 35,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 67,
						portId = "0"
					}
				}
			}
		},
		[69] = {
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
						nodeId = 85,
						portId = "1"
					}
				},
				["1"] = {
					{
						nodeId = 63,
						portId = "1"
					}
				},
				["2"] = {
					{
						nodeId = 67,
						portId = "1"
					}
				}
			}
		},
		[70] = {
			kind = 12,
			inputs = {
				resumeNpcVInput = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 78,
						portId = "In"
					}
				}
			}
		},
		[72] = {
			kind = 47,
			inputs = {
				fovBlendOutFuncVInput = "Linear",
				cancelSetPlayerCamShoulderVInput = true,
				cancelFocusToTargetVInput = true
			},
			flowIn = {
				In = 0
			}
		},
		[73] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				speedVInput = 3,
				playableStateVInput = "Emotion_Think_End",
				loopDurationVInput = 99
			},
			fields = {
				templateId = 401,
				processingTime = 2.033,
				playAniType = 1,
				isLooping = false,
				entityType = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 69,
						portId = "In"
					}
				}
			}
		},
		[74] = {
			kind = 13,
			valueIn = {
				npcIdVInput = {
					nodeId = 77,
					portId = "EntityID"
				}
			},
			fields = {
				resetOrientation = true,
				reactPreset = 3,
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
						nodeId = 26,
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
						nodeId = 38,
						portId = "In"
					}
				}
			}
		},
		[76] = {
			kind = 9,
			inputs = {
				staticIdVInput = 91661759
			},
			fields = {
				entityType = 2
			}
		},
		[77] = {
			kind = 9,
			inputs = {
				staticIdVInput = 91661761
			},
			fields = {
				entityType = 2
			}
		},
		[78] = {
			kind = 25,
			fields = {
				condition = {
					"GOTO_POSITION",
					91627065,
					nil,
					">=",
					1
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 74,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 79,
						portId = "In"
					}
				}
			}
		},
		[79] = {
			kind = 13,
			valueIn = {
				npcIdVInput = {
					nodeId = 76,
					portId = "EntityID"
				}
			},
			fields = {
				resetOrientation = true,
				reactPreset = 3,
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
						nodeId = 26,
						portId = "In"
					}
				}
			}
		},
		[80] = {
			kind = 25,
			fields = {
				condition = {
					"GOTO_POSITION",
					91627056,
					nil,
					">=",
					1
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 92,
						portId = "0"
					}
				},
				True = {
					{
						nodeId = 83,
						portId = "In"
					}
				}
			}
		},
		[82] = {
			kind = 25,
			fields = {
				condition = {
					"GOTO_POSITION",
					91627080,
					nil,
					">=",
					1
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 92,
						portId = "2"
					}
				},
				True = {
					{
						nodeId = 68,
						portId = "In"
					}
				}
			}
		},
		[83] = {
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
						nodeId = 86,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 85,
						portId = "0"
					}
				}
			}
		},
		[84] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					105.985,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		[85] = {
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
						nodeId = 84,
						portId = "In"
					}
				}
			}
		},
		[86] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 24,
				cameraMovementFuncVInput = 1,
				cameraMovementExpVInput = 0,
				blendFuncVInput = "Cubic",
				blendExponentVInput = 0,
				fovVInput = 50,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					1,
					-0.5,
					-1
				},
				positionVInput = {
					551.79,
					110.829,
					26.672
				},
				rotationVInput = {
					3.134,
					64.634,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91695864,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 87,
						portId = "In"
					}
				}
			}
		},
		[87] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 24,
				cameraMovementFuncVInput = 1,
				cameraMovementExpVInput = 0,
				blendExponentVInput = 0,
				blendTimeVInput = 20,
				fovVInput = 52,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					1,
					-0.5,
					-1
				},
				positionVInput = {
					554.526,
					112.391,
					14.938
				},
				rotationVInput = {
					338.898,
					98.668,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91695980,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[92] = {
			kind = 30,
			fields = {
				portCount = 3,
				executeOnce = false
			},
			flowIn = {
				["2"] = 0,
				["0"] = 0,
				["1"] = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 32,
						portId = "In"
					}
				}
			}
		}
	}
}
