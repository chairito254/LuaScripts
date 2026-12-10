-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91418488.lua

return {
	schema = 1,
	startNodeId = 2,
	dialogueId = 91418488,
	nodes = {
		[0] = {
			kind = 6,
			fields = {
				retFlag = 1
			},
			flowIn = {
				End = 0
			}
		},
		{
			kind = 6,
			fields = {
				retFlag = 2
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
						nodeId = 75,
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
					hideInteractionSign = true,
					showHud = true,
					toplogoComList = {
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
						actionState = true,
						vlog = true,
						teamSpeech = true,
						quest = true
					}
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
						nodeId = 79,
						portId = "In"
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
				["1"] = {
					{
						nodeId = 5,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 82,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 52,
						portId = "In"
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
						nodeId = 6,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 83,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 51,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 8,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 114,
						portId = "In"
					}
				}
			}
		},
		[8] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100701,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5070076,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 69,
						portId = "In"
					}
				}
			}
		},
		[9] = {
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
						nodeId = 63,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 68,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 89,
						portId = "In"
					}
				}
			}
		},
		[10] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100702,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 0,
				matchAudioDuration = true,
				duration = 4.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1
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
				}
			}
		},
		[11] = {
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
						nodeId = 43,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 88,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 89,
						portId = "Stop"
					}
				},
				["3"] = {
					{
						nodeId = 45,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 91,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 107,
						portId = "In"
					}
				}
			}
		},
		[12] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100703,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5070076,
				matchAudioDuration = true,
				duration = 4.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1070605951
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
				}
			}
		},
		[13] = {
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
						nodeId = 121,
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
						nodeId = 39,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 40,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 41,
						portId = "In"
					}
				}
			}
		},
		[14] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100704,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 0,
				matchAudioDuration = true,
				duration = 3,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1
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
						nodeId = 36,
						portId = "In"
					}
				}
			}
		},
		[15] = {
			kind = 7,
			fields = {
				dialogueId = 56100705
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 130,
						portId = "In"
					}
				}
			}
		},
		[17] = {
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
						nodeId = 95,
						portId = "0"
					}
				},
				["1"] = {
					{
						nodeId = 33,
						portId = "In"
					}
				}
			}
		},
		[18] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100707,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 5,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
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
		[19] = {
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
						nodeId = 122,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 20,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 28,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 29,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		[20] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100708,
				disablePresetLookAtVInput = true,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 0,
				matchAudioDuration = true,
				duration = 4.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1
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
						nodeId = 22,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 28,
						portId = "Stop"
					}
				}
			}
		},
		[22] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100709,
				disablePresetLookAtVInput = true,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 0,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1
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
				}
			}
		},
		[23] = {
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
						nodeId = 108,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 24,
						portId = "In"
					}
				}
			}
		},
		[24] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100710,
				disablePresetLookAtVInput = true,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 0,
				matchAudioDuration = true,
				duration = 2.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 25,
						portId = "In"
					}
				}
			}
		},
		[25] = {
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
						nodeId = 26,
						portId = "In"
					}
				}
			}
		},
		[26] = {
			kind = 54,
			valueIn = {
				conditionVInput = {
					nodeId = 128,
					portId = "Value"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 1,
						portId = "End"
					}
				},
				True = {
					{
						nodeId = 0,
						portId = "End"
					}
				}
			}
		},
		[28] = {
			kind = 46,
			valueIn = {
				["1"] = {
					nodeId = 60,
					portId = "animationCurveVOutput"
				}
			},
			fields = {
				volumeParamInfoCount = 1,
				volumeComponentCount = 1,
				volumeComponents = {
					{
						typeName = "VignetteComponent",
						active = false,
						parameters = {
							m_VignetteColor = {
								valueType = "color",
								overrideState = true,
								value = {
									b = 0,
									r = 0,
									g = 0,
									a = 1
								}
							},
							m_EdgeWidth = {
								valueType = "float",
								value = 0.37,
								overrideState = true
							},
							m_EdgeSoftness = {
								valueType = "float",
								value = 0.3,
								overrideState = true
							},
							m_VignetteAlpha = {
								valueType = "float",
								value = 1,
								overrideState = true
							},
							m_FisheyeFovDeg = {
								valueType = "float",
								value = 0,
								overrideState = true
							},
							m_FollowAspect = {
								valueType = "bool",
								value = true,
								overrideState = true
							}
						}
					}
				},
				volumeParamInfo = {
					{
						volumeTypeName = "VignetteComponent",
						params = {
							{
								paramIndex = 1,
								name = "宽度"
							}
						}
					}
				}
			},
			dynamicInputs = {
				"1"
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[29] = {
			kind = 5,
			inputs = {
				playableStateVInput = "SquatFall_End",
				staticIdVInput = 2
			},
			fields = {
				templateId = 301,
				processingTime = 5.667,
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
						nodeId = 30,
						portId = "In"
					}
				}
			}
		},
		[30] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_LookAround02",
				staticIdVInput = 2
			},
			fields = {
				templateId = 301,
				processingTime = 9.633,
				playAniType = 1,
				isLooping = false,
				entityType = 0
			},
			flowIn = {
				In = 0
			}
		},
		[32] = {
			kind = 28,
			inputs = {
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[33] = {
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
						nodeId = 34,
						portId = "In"
					}
				}
			}
		},
		[34] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					63.945,
					0
				},
				targetPositionVInput = {
					-115.744,
					185.068,
					-1124.594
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
						nodeId = 35,
						portId = "In"
					}
				}
			}
		},
		[35] = {
			kind = 20,
			inputs = {
				staticIdVInput = -1070605951
			},
			flowIn = {
				In = 0
			}
		},
		[36] = {
			kind = 7,
			fields = {
				dialogueId = 56100706
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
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
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 95,
						portId = "1"
					}
				},
				["1"] = {
					{
						nodeId = 38,
						portId = "In"
					}
				}
			}
		},
		[38] = {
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
						nodeId = 34,
						portId = "In"
					}
				}
			}
		},
		[39] = {
			kind = 46,
			valueIn = {
				["1"] = {
					nodeId = 59,
					portId = "animationCurveVOutput"
				}
			},
			fields = {
				volumeParamInfoCount = 1,
				volumeComponentCount = 1,
				volumeComponents = {
					{
						typeName = "VignetteComponent",
						active = false,
						parameters = {
							m_VignetteColor = {
								valueType = "color",
								overrideState = true,
								value = {
									b = 0,
									r = 0,
									g = 0,
									a = 1
								}
							},
							m_EdgeWidth = {
								valueType = "float",
								value = 0.37,
								overrideState = true
							},
							m_EdgeSoftness = {
								valueType = "float",
								value = 0.3,
								overrideState = true
							},
							m_VignetteAlpha = {
								valueType = "float",
								value = 1,
								overrideState = true
							},
							m_FisheyeFovDeg = {
								valueType = "float",
								value = 0,
								overrideState = true
							},
							m_FollowAspect = {
								valueType = "bool",
								value = true,
								overrideState = true
							}
						}
					}
				},
				volumeParamInfo = {
					{
						volumeTypeName = "VignetteComponent",
						params = {
							{
								paramIndex = 1,
								name = "宽度"
							}
						}
					}
				}
			},
			dynamicInputs = {
				"1"
			},
			flowIn = {
				In = 0
			}
		},
		[40] = {
			kind = 28,
			inputs = {
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[41] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "DBNO_DownFromLoco",
				defaultTransStateVInput = "DBNO_Idle"
			},
			fields = {
				templateId = 401,
				processingTime = 1.75,
				playAniType = 1,
				isLooping = false,
				entityType = 0
			},
			flowIn = {
				In = 0
			}
		},
		[43] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 1.25,
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					86.359,
					2.443,
					-2.74
				},
				positionVInput = {
					-115.544,
					185.365,
					-1123.801
				},
				rotationVInput = {
					4.134,
					280.672,
					-0.002
				}
			},
			fields = {
				focalDistance = 140,
				fStop = 20,
				cameraId = 91572823,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 100,
				recombineQuality = 0,
				openDof = true
			},
			flowIn = {
				In = 0
			}
		},
		[44] = {
			kind = 19,
			inputs = {
				staticIdVInput = -1070605951,
				faceMoveDirectionVInput = false,
				moveTypeVInput = 0,
				moveModeVInput = 1,
				targetEulerAngleVInput = {
					0,
					3.291,
					0
				},
				targetPositionVInput = {
					-116.942,
					185.112,
					-1123.339
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							time = 0,
							value = 0,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1
						},
						{
							inTangent = 1,
							time = 1,
							value = 1,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[45] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Hit_L",
				staticIdVInput = -1070605951
			},
			fields = {
				templateId = 5070076,
				processingTime = 0.933,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 92,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 44,
						portId = "In"
					}
				}
			}
		},
		[51] = {
			kind = 46,
			fields = {
				volumeComponentCount = 1,
				volumeComponents = {
					{
						typeName = "VignetteComponent",
						active = false,
						parameters = {
							m_VignetteColor = {
								valueType = "color",
								overrideState = true,
								value = {
									b = 0,
									r = 0,
									g = 0,
									a = 1
								}
							},
							m_EdgeWidth = {
								valueType = "float",
								value = 0.41,
								overrideState = true
							},
							m_EdgeSoftness = {
								valueType = "float",
								value = 0.154,
								overrideState = true
							},
							m_VignetteAlpha = {
								valueType = "float",
								value = 1,
								overrideState = true
							},
							m_FisheyeFovDeg = {
								valueType = "float",
								value = 0,
								overrideState = true
							},
							m_FollowAspect = {
								valueType = "bool",
								value = false,
								overrideState = true
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[52] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5070076,
				positionVInput = {
					-126.354,
					183.797,
					-1125.604
				},
				rotationVInput = {
					0,
					95.445,
					0
				}
			},
			fields = {
				entityId = -1070605951,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 102,
						portId = "In"
					}
				}
			}
		},
		[54] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					94.57,
					0
				},
				targetPositionVInput = {
					-110.884,
					185.346,
					-1125.183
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
						nodeId = 25,
						portId = "In"
					}
				}
			}
		},
		[59] = {
			kind = 59,
			fields = {
				animationCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							time = 0,
							value = 0,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0
						},
						{
							inTangent = 0,
							time = 2,
							value = 0.5,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0
						}
					}
				}
			}
		},
		[60] = {
			kind = 59,
			fields = {
				animationCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							time = 0,
							value = 1,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0
						},
						{
							inTangent = 0,
							time = 2,
							value = 0.5,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0
						}
					}
				}
			}
		},
		[62] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$P_XParticle_LongLightning.prefab",
				postionVInput = {
					-104.814,
					186.303,
					-1119.707
				},
				rotationVInput = {
					355.226,
					80.098,
					346.162
				}
			},
			fields = {
				playOne = true
			},
			flowIn = {
				In = 0
			}
		},
		[63] = {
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
						nodeId = 64,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 65,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 67,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 86,
						portId = "In"
					}
				}
			}
		},
		[64] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$P_XParticle_LongLightning.prefab",
				postionVInput = {
					-88.499,
					188.183,
					-1125.664
				},
				rotationVInput = {
					354.866,
					84.57,
					1.393
				}
			},
			fields = {
				playOne = true
			},
			flowIn = {
				In = 0
			}
		},
		[65] = {
			kind = 4,
			fields = {
				delayTime = 0.8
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
		[66] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$P_XParticle_LongLightning.prefab",
				postionVInput = {
					-106.401,
					186.193,
					-1123.272
				},
				rotationVInput = {
					4.783,
					325.212,
					1.887
				}
			},
			fields = {
				playOne = true
			},
			flowIn = {
				In = 0
			}
		},
		[67] = {
			kind = 4,
			fields = {
				delayTime = 1.2
			},
			flowIn = {
				In = 0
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
						nodeId = 73,
						portId = "In"
					}
				}
			}
		},
		[69] = {
			kind = 12,
			flowIn = {
				In = 0
			}
		},
		[70] = {
			kind = 49,
			valueIn = {
				effectIdVInput = {
					nodeId = 64,
					portId = "EffectID"
				},
				generatorIdVInput = {
					nodeId = 64,
					portId = "GeneratorID"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 72,
						portId = "In"
					}
				}
			}
		},
		[71] = {
			kind = 49,
			valueIn = {
				effectIdVInput = {
					nodeId = 66,
					portId = "EffectID"
				},
				generatorIdVInput = {
					nodeId = 66,
					portId = "GeneratorID"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[72] = {
			kind = 49,
			valueIn = {
				effectIdVInput = {
					nodeId = 62,
					portId = "EffectID"
				},
				generatorIdVInput = {
					nodeId = 62,
					portId = "GeneratorID"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 71,
						portId = "In"
					}
				}
			}
		},
		[73] = {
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
						nodeId = 74,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 10,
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
						nodeId = 120,
						portId = "In"
					}
				}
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
						nodeId = 70,
						portId = "In"
					}
				}
			}
		},
		[75] = {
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
						nodeId = 3,
						portId = "In"
					}
				}
			}
		},
		[76] = {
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
						nodeId = 4,
						portId = "In"
					}
				}
			}
		},
		[79] = {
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
						nodeId = 76,
						portId = "In"
					}
				}
			}
		},
		[80] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					86.359,
					2.443,
					-2.74
				},
				positionVInput = {
					-125.011,
					184.961,
					-1123.308
				},
				rotationVInput = {
					346.43,
					96.237,
					-0.002
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91655951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[82] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					80.893,
					0
				},
				targetPositionVInput = {
					-125.85,
					183.684,
					-1124.63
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
						nodeId = 115,
						portId = "In"
					}
				}
			}
		},
		[83] = {
			kind = 3,
			inputs = {
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					86.359,
					2.443,
					-2.74
				},
				positionVInput = {
					-127.368,
					184.382,
					-1124.168
				},
				rotationVInput = {
					344.711,
					92.112,
					-0.002
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91655957,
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
				Finish = {
					{
						nodeId = 80,
						portId = "In"
					}
				}
			}
		},
		[85] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -1070605951,
				staticIdVInput = 2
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
		[86] = {
			kind = 56,
			fields = {
				shakeType = 1,
				cameraShakeItem = {
					shakeDissipation = 28,
					shakeRadius = -1,
					decayTime = 2,
					sustainTime = 1,
					attackTime = 0,
					holdForever = false,
					playSpace = 0,
					shakeType = 1,
					flags = 0,
					shakeFrequency = 10,
					shakeRadiusCurve = {
						postWrapMode = 8,
						preWrapMode = 8,
						keys = {
							{
								inTangent = 0,
								time = 0,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							},
							{
								inTangent = 0,
								time = 1,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							}
						}
					},
					shakePos = {
						0,
						0,
						0
					},
					noisePosAmplitudes = {
						0,
						0,
						0
					},
					noiseRotAmplitudes = {
						3,
						3,
						3
					},
					shakeFrequencyCurve = {
						postWrapMode = 8,
						preWrapMode = 8,
						keys = {
							{
								inTangent = 0,
								time = 0,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							},
							{
								inTangent = 0,
								time = 1,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							}
						}
					},
					noisePosSeeds = {
						0,
						0,
						0
					},
					noiseRotSeeds = {
						0,
						0,
						0
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 127,
						portId = "In"
					}
				}
			}
		},
		[88] = {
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
						nodeId = 12,
						portId = "In"
					}
				}
			}
		},
		[89] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Shock",
				staticIdVInput = 2
			},
			fields = {
				templateId = 303,
				processingTime = 4.333,
				playAniType = 1,
				isLooping = false,
				entityType = 0
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[90] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = -1070605951
			},
			flowIn = {
				In = 0
			}
		},
		[91] = {
			kind = 56,
			fields = {
				shakeType = 1,
				cameraShakeItem = {
					shakeDissipation = 28,
					shakeRadius = -1,
					decayTime = 2,
					sustainTime = 0.1,
					attackTime = 0,
					holdForever = true,
					playSpace = 0,
					shakeType = 1,
					flags = 0,
					shakeFrequency = 6,
					shakeRadiusCurve = {
						postWrapMode = 8,
						preWrapMode = 8,
						keys = {
							{
								inTangent = 0,
								time = 0,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							},
							{
								inTangent = 0,
								time = 1,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							}
						}
					},
					shakePos = {
						0,
						0,
						0
					},
					noisePosAmplitudes = {
						0,
						0,
						0
					},
					noiseRotAmplitudes = {
						4.5,
						3,
						4
					},
					shakeFrequencyCurve = {
						postWrapMode = 8,
						preWrapMode = 8,
						keys = {
							{
								inTangent = 0,
								time = 0,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							},
							{
								inTangent = 0,
								time = 1,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							}
						}
					},
					noisePosSeeds = {
						0,
						0,
						0
					},
					noiseRotSeeds = {
						0,
						0,
						0
					}
				}
			},
			flowIn = {
				In = 0,
				stop = 1
			}
		},
		[92] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_AngryLoop",
				staticIdVInput = -1070605951
			},
			fields = {
				templateId = 5070076,
				processingTime = 2.483,
				playAniType = 1,
				isLooping = true,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[95] = {
			kind = 30,
			fields = {
				portCount = 2,
				executeOnce = false
			},
			flowIn = {
				["0"] = 0,
				["1"] = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 97,
						portId = "In"
					}
				}
			}
		},
		[97] = {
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
						nodeId = 18,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 91,
						portId = "stop"
					}
				}
			}
		},
		[102] = {
			kind = 19,
			inputs = {
				speedVInput = 0.75,
				moveTypeVInput = 2,
				targetEulerAngleVInput = {
					0,
					52.303,
					0
				},
				targetPositionVInput = {
					-119.413,
					184.473,
					-1123.938
				}
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 52,
					portId = "EntityID"
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							time = 0,
							value = 0,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1
						},
						{
							inTangent = 1,
							time = 1,
							value = 1,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[106] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Emotion_Shock_Start",
				defaultTransStateVInput = "Emotion_Shock_Loop"
			},
			fields = {
				templateId = 401,
				processingTime = 1,
				playAniType = 1,
				isLooping = false,
				entityType = 0
			},
			flowIn = {
				In = 0
			}
		},
		[107] = {
			kind = 4,
			fields = {
				delayTime = 0.1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 106,
						portId = "In"
					}
				}
			}
		},
		[108] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					86.359,
					2.443,
					-2.74
				},
				positionVInput = {
					-118.639,
					185.939,
					-1125.021
				},
				rotationVInput = {
					2.314,
					83.287,
					0.054
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91686735,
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
				Finish = {
					{
						nodeId = 111,
						portId = "In"
					}
				}
			}
		},
		[111] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 42,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					86.359,
					2.443,
					-2.74
				},
				positionVInput = {
					-119.872,
					185.522,
					-1124.347
				},
				rotationVInput = {
					353.376,
					91.186,
					0.054
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91656089,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[114] = {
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
						nodeId = 9,
						portId = "In"
					}
				}
			}
		},
		[115] = {
			kind = 19,
			inputs = {
				staticIdVInput = 2,
				speedVInput = 0.8,
				moveTypeVInput = 2,
				targetEulerAngleVInput = {
					0,
					87.791,
					0
				},
				targetPositionVInput = {
					-120.507,
					184.147,
					-1123.503
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							time = 0,
							value = 0,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1
						},
						{
							inTangent = 1,
							time = 1,
							value = 1,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[120] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					87.791,
					0
				},
				targetPositionVInput = {
					-120.507,
					184.147,
					-1123.503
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
						nodeId = 85,
						portId = "In"
					}
				}
			}
		},
		[121] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 1.5,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					86.359,
					2.443,
					-2.74
				},
				positionVInput = {
					-118.908,
					184.656,
					-1123.941
				},
				rotationVInput = {
					8.842,
					288.436,
					359.749
				}
			},
			fields = {
				focalDistance = 150,
				fStop = 4,
				cameraId = 91686772,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 100,
				recombineQuality = 0,
				openDof = true
			},
			flowIn = {
				In = 0
			}
		},
		[122] = {
			kind = 3,
			inputs = {
				fovVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					86.359,
					2.443,
					-2.74
				},
				positionVInput = {
					-104.971,
					187.794,
					-1127.012
				},
				rotationVInput = {
					14.69,
					278.974,
					0.055
				}
			},
			fields = {
				focalDistance = 634,
				fStop = 16.78,
				cameraId = 91686793,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 123,
						portId = "In"
					}
				}
			}
		},
		[123] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					86.359,
					2.443,
					-2.74
				},
				positionVInput = {
					-105.907,
					188.27,
					-1125.242
				},
				rotationVInput = {
					15.378,
					272.959,
					0.055
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91686798,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[124] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					86.359,
					2.443,
					-2.74
				},
				positionVInput = {
					-116.999,
					185.35,
					-1123.907
				},
				rotationVInput = {
					7.294,
					273.966,
					0.002
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 20,
				cameraId = 91686868,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 250,
				recombineQuality = 0,
				openDof = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 125,
						portId = "In"
					}
				}
			}
		},
		[125] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					86.359,
					2.443,
					-2.74
				},
				positionVInput = {
					-117.26,
					185.258,
					-1124.028
				},
				rotationVInput = {
					5.232,
					276.372,
					0.002
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[126] = {
			kind = 56,
			fields = {
				shakeType = 1,
				cameraShakeItem = {
					shakeDissipation = 28,
					shakeRadius = -1,
					decayTime = 2,
					sustainTime = 0.1,
					attackTime = 0,
					holdForever = false,
					playSpace = 0,
					shakeType = 1,
					flags = 0,
					shakeFrequency = 10,
					shakeRadiusCurve = {
						postWrapMode = 8,
						preWrapMode = 8,
						keys = {
							{
								inTangent = 0,
								time = 0,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							},
							{
								inTangent = 0,
								time = 1,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							}
						}
					},
					shakePos = {
						0,
						0,
						0
					},
					noisePosAmplitudes = {
						0,
						0,
						0
					},
					noiseRotAmplitudes = {
						3,
						3,
						3
					},
					shakeFrequencyCurve = {
						postWrapMode = 8,
						preWrapMode = 8,
						keys = {
							{
								inTangent = 0,
								time = 0,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							},
							{
								inTangent = 0,
								time = 1,
								value = 1,
								weightedMode = 0,
								outWeight = 0,
								inWeight = 0,
								outTangent = 0
							}
						}
					},
					noisePosSeeds = {
						0,
						0,
						0
					},
					noiseRotSeeds = {
						0,
						0,
						0
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[127] = {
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
						nodeId = 126,
						portId = "In"
					}
				}
			}
		},
		[128] = {
			kind = 44,
			fields = {
				variableName = "myBoolean"
			}
		},
		[130] = {
			kind = 87,
			inputs = {
				valueVInput = true
			},
			fields = {
				variableName = "myBoolean"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 17,
						portId = "In"
					}
				}
			}
		}
	},
	blackboard = {
		myBoolean = false
	}
}
