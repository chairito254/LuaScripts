-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91408275.lua

return {
	startNodeId = 1,
	dialogueId = 91408275,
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
						nodeId = 10,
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
						teamSpeech = true,
						vlog = true,
						actionState = true,
						battleRoom = true,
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
						nodeId = 9,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 11,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604074,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 5,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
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
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604075,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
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
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604076,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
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
				}
			}
		},
		[7] = {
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
		[8] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[9] = {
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
						nodeId = 8,
						portId = "End"
					}
				}
			}
		},
		[10] = {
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
						nodeId = 2,
						portId = "In"
					}
				}
			}
		},
		[11] = {
			kind = 2,
			fields = {
				portCount = 10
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
				},
				["1"] = {
					{
						nodeId = 12,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 14,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 15,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 16,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 18,
						portId = "In"
					}
				},
				["6"] = {
					{
						nodeId = 17,
						portId = "In"
					}
				},
				["7"] = {
					{
						nodeId = 20,
						portId = "In"
					}
				},
				["8"] = {
					{
						nodeId = 24,
						portId = "In"
					}
				}
			}
		},
		[12] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					923.343,
					97.876,
					-707.404
				},
				rotationVInput = {
					355.278,
					207.119,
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
				cameraId = 91678449,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[14] = {
			kind = 20,
			inputs = {
				staticIdVInput = 91679629
			},
			flowIn = {
				In = 0
			}
		},
		[15] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020032,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					915.31,
					96.51,
					-721.59
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1400317793
			},
			flowIn = {
				In = 0
			}
		},
		[16] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020016,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					922.103,
					96.514,
					-711.095
				},
				rotationVInput = {
					0,
					208.151,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1500591398
			},
			flowIn = {
				In = 0
			}
		},
		[17] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020022,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					919.513,
					96.516,
					-709.956
				},
				rotationVInput = {
					0,
					210.078,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1499232869
			},
			flowIn = {
				In = 0
			}
		},
		[18] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020034,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					923.985,
					96.507,
					-710.929
				},
				rotationVInput = {
					0,
					212.89,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -473387587
			},
			flowIn = {
				In = 0
			}
		},
		[20] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					205.917,
					0
				},
				targetPositionVInput = {
					920.89,
					96.516,
					-710.04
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
						nodeId = 4,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 22,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 25,
						portId = "In"
					}
				}
			}
		},
		[22] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					923.343,
					97.876,
					-707.404
				},
				rotationVInput = {
					355.278,
					207.119,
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
				cameraId = 91679635,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 23,
						portId = "In"
					}
				}
			}
		},
		[23] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 4.4,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					917.484,
					97.854,
					-717.76
				},
				rotationVInput = {
					347.715,
					212.964,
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
				cameraId = 91679634,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[24] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1400317793,
				playableStateVInput = "Behav_SleepLoop"
			},
			fields = {
				isLooping = true,
				entityType = 2,
				templateId = 5020032,
				processingTime = 2.667,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[25] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1400317793,
				playableStateVInput = "Behav_SleepEnd"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020032,
				processingTime = 0,
				playAniType = 1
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
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_AngryStart",
				staticIdVInput = -1400317793,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020032,
				processingTime = 0,
				playAniType = 1,
				aniStateList = {
					"Behav_AngryStart",
					"Behav_AngryLoop",
					"Behav_AngryEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[27] = {
			kind = 2,
			fields = {
				portCount = 11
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
				},
				["1"] = {
					{
						nodeId = 36,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 32,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 33,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 34,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 35,
						portId = "In"
					}
				},
				["6"] = {
					{
						nodeId = 38,
						portId = "In"
					}
				}
			}
		},
		[32] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1500591398,
				loopDurationVInput = 5,
				playableStateVInput = "Emotion_Shock"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 0,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[33] = {
			kind = 5,
			inputs = {
				staticIdVInput = -473387587,
				playableStateVInput = "Behav_Angry"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020034,
				processingTime = 5.083,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[34] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1499232869,
				playableStateVInput = "Behav_Angry"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020022,
				processingTime = 4.833,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[35] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Firm_Start",
				staticIdVInput = 2,
				loopDurationVInput = 99,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 4,
				processingTime = 0,
				playAniType = 1,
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
		[36] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					917.991,
					97.787,
					-710.826
				},
				rotationVInput = {
					5.42,
					80.37,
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
				cameraId = 91679649,
				visualizeDOF = false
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
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 5.5,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					917.753,
					98.82,
					-713.157
				},
				rotationVInput = {
					8.514,
					60.603,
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
				cameraId = 91679650,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[38] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -1400317793
						},
						watchers = {
							{
								staticId = 2
							},
							{
								staticId = -1500591398
							},
							{
								staticId = -1499232869
							},
							{
								staticId = -473387587
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		}
	}
}
