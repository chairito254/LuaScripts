-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91698765.lua

return {
	startNodeId = 1,
	dialogueId = 91698765,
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
					resetAllActions = true,
					blockEvent = true,
					modeType = 2,
					blockCameraZoom = true,
					hideTopLogo = false,
					hideMarkShare = false,
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					disableSpaceFollow = true,
					applyStateConflict = true,
					pauseNearbyMonsterAI = false,
					enhanceAmbientIntensity = false,
					exitCatchMode = true
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 54,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 88,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 0.8,
				fovVInput = 60,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1001.24,
					124.04,
					-320.79
				},
				rotationVInput = {
					18,
					27.084,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				cameraId = 91698803,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				recombineQuality = 0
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
			kind = 62,
			inputs = {
				playableStateVInput = "SneakIdle",
				characterStateVInput = 164,
				staticIdVInput = 1
			},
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
			kind = 3,
			inputs = {
				blendTimeVInput = 0.8,
				fovVInput = 60,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1001.24,
					124.04,
					-320.79
				},
				rotationVInput = {
					18,
					27.084,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				cameraId = 91698806,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 89,
						portId = "In"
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
						nodeId = 8,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 11,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 35,
			fields = {
				portCount = 2,
				maxAwaitTime = -1
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 63,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 62,
			inputs = {
				playableStateVInput = "Walk",
				characterStateVInput = 164,
				staticIdVInput = 91698710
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
			kind = 19,
			inputs = {
				staticIdVInput = 91698710,
				moveModeVInput = 1,
				maxLimitTimeVInput = 0,
				durationVInput = 3.2,
				targetEulerAngleVInput = {
					0,
					195.461,
					0
				},
				targetPositionVInput = {
					1001.23,
					118.33,
					-310.03
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							outWeight = 0,
							value = 0,
							outTangent = 1,
							time = 0,
							inWeight = 0,
							inTangent = 0,
							weightedMode = 0
						},
						{
							outWeight = 0,
							value = 1,
							outTangent = 0,
							time = 1,
							inWeight = 0,
							inTangent = 1,
							weightedMode = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 10,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 62,
			inputs = {
				characterStateVInput = 4,
				staticIdVInput = 91698710
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 7,
						portId = "0"
					}
				}
			}
		},
		{
			kind = 62,
			inputs = {
				playableStateVInput = "Walk",
				characterStateVInput = 164,
				staticIdVInput = 91698711
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 12,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 19,
			inputs = {
				staticIdVInput = 91698711,
				moveModeVInput = 1,
				maxLimitTimeVInput = 0,
				durationVInput = 3.2,
				targetEulerAngleVInput = {
					0,
					202.714,
					0
				},
				targetPositionVInput = {
					1011.23,
					121.1,
					-312.03
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							outWeight = 0,
							value = 0,
							outTangent = 1,
							time = 0,
							inWeight = 0,
							inTangent = 0,
							weightedMode = 0
						},
						{
							outWeight = 0,
							value = 1,
							outTangent = 0,
							time = 1,
							inWeight = 0,
							inTangent = 1,
							weightedMode = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 13,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 62,
			inputs = {
				characterStateVInput = 4,
				staticIdVInput = 91698711
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 7,
						portId = "1"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 0.8,
				fovVInput = 60,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1001.24,
					124.04,
					-320.79
				},
				rotationVInput = {
					18,
					27.084,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				cameraId = 91698815,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 15,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 17,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 19,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 21,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 35,
			fields = {
				portCount = 3,
				maxAwaitTime = -1
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0,
				["2"] = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 25,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 62,
			inputs = {
				characterStateVInput = 89,
				staticIdVInput = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 18,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Idle",
				playableStateVInput = "SneakOutGround",
				fadeDurationVInput = 0.1,
				staticIdVInput = 1
			},
			fields = {
				entityType = 1,
				templateId = 1063100,
				processingTime = 3,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 16,
						portId = "0"
					}
				}
			}
		},
		{
			kind = 62,
			inputs = {
				characterStateVInput = 89,
				staticIdVInput = 91698610
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 20,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Idle",
				playableStateVInput = "SneakOutGround",
				fadeDurationVInput = 0.1,
				staticIdVInput = 91698610
			},
			fields = {
				entityType = 2,
				templateId = 889998,
				processingTime = 3,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 16,
						portId = "1"
					}
				}
			}
		},
		{
			kind = 62,
			inputs = {
				characterStateVInput = 89,
				staticIdVInput = 91698611
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 22,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Idle",
				playableStateVInput = "SneakOutGround",
				fadeDurationVInput = 0.1,
				staticIdVInput = 91698611
			},
			fields = {
				entityType = 2,
				templateId = 889998,
				processingTime = 3,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 16,
						portId = "2"
					}
				}
			}
		},
		[25] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 0.8,
				fovVInput = 60,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1001.24,
					124.04,
					-320.79
				},
				rotationVInput = {
					18,
					27.084,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				cameraId = 91698826,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				recombineQuality = 0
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
		[26] = {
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
						nodeId = 66,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 67,
						portId = "In"
					}
				}
			}
		},
		[27] = {
			kind = 35,
			fields = {
				portCount = 2,
				maxAwaitTime = -1
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 36,
						portId = "In"
					}
				}
			}
		},
		[28] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Idle",
				playableStateVInput = "Behav_Alert",
				fadeDurationVInput = 0.1,
				staticIdVInput = 91698710
			},
			fields = {
				entityType = 2,
				templateId = 889999,
				processingTime = 3,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 29,
						portId = "In"
					}
				}
			}
		},
		[29] = {
			kind = 62,
			inputs = {
				playableStateVInput = "RunLoop",
				characterStateVInput = 164,
				staticIdVInput = 91698710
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
		[30] = {
			kind = 19,
			inputs = {
				staticIdVInput = 91698710,
				moveModeVInput = 1,
				maxLimitTimeVInput = 0,
				durationVInput = 1.6,
				targetPositionVInput = {
					997.23,
					118.34,
					-310.03
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							outWeight = 0,
							value = 0,
							outTangent = 1,
							time = 0,
							inWeight = 0,
							inTangent = 0,
							weightedMode = 0
						},
						{
							outWeight = 0,
							value = 1,
							outTangent = 0,
							time = 1,
							inWeight = 0,
							inTangent = 1,
							weightedMode = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 31,
						portId = "In"
					}
				}
			}
		},
		[31] = {
			kind = 62,
			inputs = {
				characterStateVInput = 4,
				staticIdVInput = 91698710
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 68,
						portId = "In"
					}
				}
			}
		},
		[32] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Idle",
				playableStateVInput = "Behav_Alert",
				fadeDurationVInput = 0.1,
				staticIdVInput = 91698711
			},
			fields = {
				entityType = 2,
				templateId = 889999,
				processingTime = 3,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 33,
						portId = "In"
					}
				}
			}
		},
		[33] = {
			kind = 62,
			inputs = {
				playableStateVInput = "RunLoop",
				characterStateVInput = 164,
				staticIdVInput = 91698711
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 34,
						portId = "In"
					}
				}
			}
		},
		[34] = {
			kind = 19,
			inputs = {
				staticIdVInput = 91698711,
				moveModeVInput = 1,
				maxLimitTimeVInput = 0,
				durationVInput = 1.6,
				targetPositionVInput = {
					1015.23,
					122.17,
					-312.03
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							outWeight = 0,
							value = 0,
							outTangent = 1,
							time = 0,
							inWeight = 0,
							inTangent = 0,
							weightedMode = 0
						},
						{
							outWeight = 0,
							value = 1,
							outTangent = 0,
							time = 1,
							inWeight = 0,
							inTangent = 1,
							weightedMode = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 35,
						portId = "In"
					}
				}
			}
		},
		[35] = {
			kind = 62,
			inputs = {
				characterStateVInput = 4,
				staticIdVInput = 91698711
			},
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
		[36] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 0.8,
				fovVInput = 60,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1001.24,
					124.04,
					-320.79
				},
				rotationVInput = {
					18,
					27.084,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				cameraId = 91698837,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 37,
						portId = "In"
					}
				}
			}
		},
		[37] = {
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
						nodeId = 70,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 71,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 72,
						portId = "In"
					}
				}
			}
		},
		[38] = {
			kind = 35,
			fields = {
				portCount = 3,
				maxAwaitTime = -1
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0,
				["2"] = 0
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
		[39] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Idle",
				playableStateVInput = "Behav_Happy",
				fadeDurationVInput = 0.1,
				staticIdVInput = 1
			},
			fields = {
				entityType = 1,
				templateId = 1063100,
				processingTime = 4,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 38,
						portId = "0"
					}
				}
			}
		},
		[40] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Idle",
				playableStateVInput = "Behav_Happy",
				fadeDurationVInput = 0.1,
				staticIdVInput = 91698610
			},
			fields = {
				entityType = 2,
				templateId = 889998,
				processingTime = 4,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 38,
						portId = "1"
					}
				}
			}
		},
		[41] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "Idle",
				playableStateVInput = "Behav_Happy",
				fadeDurationVInput = 0.1,
				staticIdVInput = 91698611
			},
			fields = {
				entityType = 2,
				templateId = 889998,
				processingTime = 4,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 38,
						portId = "2"
					}
				}
			}
		},
		[43] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91698791,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = 91698610,
				npcId = 889998,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 80,
						portId = "In"
					}
				}
			}
		},
		[44] = {
			kind = 21,
			inputs = {
				blendTimeVInput = 0.4
			},
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 45,
						portId = "In"
					}
				}
			}
		},
		[45] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 1
			},
			fields = {
				entityType = 1,
				templateId = 1063100,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 46,
						portId = "In"
					}
				}
			}
		},
		[46] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91698610
			},
			fields = {
				entityType = 2,
				templateId = 889998,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 47,
						portId = "In"
					}
				}
			}
		},
		[47] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91698611
			},
			fields = {
				entityType = 2,
				templateId = 889998,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 82,
						portId = "In"
					}
				}
			}
		},
		[49] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91698710
			},
			fields = {
				entityType = 2,
				templateId = 889999,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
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
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91698711
			},
			fields = {
				entityType = 2,
				templateId = 889999,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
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
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 52,
						portId = "In"
					}
				}
			}
		},
		[52] = {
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
						nodeId = 74,
						portId = "In"
					}
				}
			}
		},
		[53] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[54] = {
			kind = 21,
			inputs = {
				blendTimeVInput = 0.4
			},
			fields = {
				disableAllCameras = false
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
		[55] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 1
			},
			fields = {
				entityType = 1,
				templateId = 1063100,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 56,
						portId = "In"
					}
				}
			}
		},
		[56] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91698610
			},
			fields = {
				entityType = 2,
				templateId = 889998,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 57,
						portId = "In"
					}
				}
			}
		},
		[57] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91698611
			},
			fields = {
				entityType = 2,
				templateId = 889998,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 85,
						portId = "In"
					}
				}
			}
		},
		[59] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91698710
			},
			fields = {
				entityType = 2,
				templateId = 889999,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 60,
						portId = "In"
					}
				}
			}
		},
		[60] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91698711
			},
			fields = {
				entityType = 2,
				templateId = 889999,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 61,
						portId = "In"
					}
				}
			}
		},
		[61] = {
			kind = 12,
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
		[62] = {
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
						nodeId = 75,
						portId = "In"
					}
				}
			}
		},
		[63] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91698710
			},
			fields = {
				duration = 2,
				emojiName = "Love"
			},
			flowIn = {
				In = 0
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
			kind = 29,
			inputs = {
				staticIdVInput = 91698711
			},
			fields = {
				duration = 2,
				emojiName = "Love"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 65,
						portId = "In"
					}
				}
			}
		},
		[65] = {
			kind = 4,
			fields = {
				delayTime = 2.1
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
		[66] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91698710
			},
			fields = {
				duration = 4.5,
				emojiName = "Fear"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 28,
						portId = "In"
					}
				}
			}
		},
		[67] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91698711
			},
			fields = {
				duration = 4.5,
				emojiName = "Fear"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		[68] = {
			kind = 66,
			inputs = {
				durationVInput = 0.35
			},
			fields = {
				staticIdList = {
					[1] = 91698710
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 27,
						portId = "0"
					}
				}
			}
		},
		[69] = {
			kind = 66,
			inputs = {
				durationVInput = 0.35
			},
			fields = {
				staticIdList = {
					[1] = 91698711
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 27,
						portId = "1"
					}
				}
			}
		},
		[70] = {
			kind = 29,
			inputs = {
				staticIdVInput = 1
			},
			fields = {
				duration = 5,
				emojiName = "Happy"
			},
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
		[71] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91698610
			},
			fields = {
				duration = 5,
				emojiName = "Happy"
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
		[72] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91698611
			},
			fields = {
				duration = 5,
				emojiName = "Happy"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 41,
						portId = "In"
					}
				}
			}
		},
		[74] = {
			kind = 58,
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 0,
						portId = "End"
					}
				}
			}
		},
		[75] = {
			kind = 58,
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 53,
						portId = "End"
					}
				}
			}
		},
		[76] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 1
			},
			fields = {
				entityType = 1,
				templateId = 1063100,
				processingTime = 1,
				playAniType = 1,
				isLooping = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 77,
						portId = "In"
					}
				}
			}
		},
		[77] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91698610
			},
			fields = {
				entityType = 2,
				templateId = 889998,
				processingTime = 1,
				playAniType = 1,
				isLooping = true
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
		[78] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0.1,
				playableStateVInput = "Idle",
				playOnEntityVInput = true,
				staticIdVInput = 91698611
			},
			fields = {
				entityType = 2,
				templateId = 889998,
				processingTime = 1,
				playAniType = 1,
				isLooping = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 43,
						portId = "In"
					}
				}
			}
		},
		[80] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91698793,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = 91698611,
				npcId = 889998,
				matchAudioDuration = true,
				duration = 6,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
		[81] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91698794,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = 91698610,
				npcId = 889998,
				matchAudioDuration = true,
				duration = 6,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
		[82] = {
			kind = 34,
			inputs = {
				pauseVInput = false,
				staticIdVInput = 91698610
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 83,
						portId = "In"
					}
				}
			}
		},
		[83] = {
			kind = 34,
			inputs = {
				pauseVInput = false,
				staticIdVInput = 91698611
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 49,
						portId = "In"
					}
				}
			}
		},
		[85] = {
			kind = 34,
			inputs = {
				pauseVInput = false,
				staticIdVInput = 91698610
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 86,
						portId = "In"
					}
				}
			}
		},
		[86] = {
			kind = 34,
			inputs = {
				pauseVInput = false,
				staticIdVInput = 91698611
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 59,
						portId = "In"
					}
				}
			}
		},
		[88] = {
			kind = 66,
			inputs = {
				resetOnFinishVInput = true,
				durationVInput = 0
			},
			fields = {
				staticIdList = {
					[1] = 91698710,
					[2] = 91698711
				}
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
		[89] = {
			kind = 66,
			inputs = {
				isVisibleVInput = true,
				durationVInput = 0.25
			},
			fields = {
				staticIdList = {
					[1] = 91698710,
					[2] = 91698711
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 6,
						portId = "In"
					}
				}
			}
		}
	}
}
