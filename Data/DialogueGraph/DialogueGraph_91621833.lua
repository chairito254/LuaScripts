-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91621833.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91621833,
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
						nodeId = 11,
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
					modeType = 2,
					blockCameraZoom = true,
					hideTopLogo = true,
					hideMarkShare = false,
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
					toplogoComList = {
						bubble = true,
						battleRoom = true,
						alert = true,
						actionState = true,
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
						callFriends = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 10,
						portId = "In"
					}
				},
				Out = {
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
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603250,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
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
				npcStaticId = -1025904611,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 5.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 57,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6603251,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 6603252,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0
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
		[9] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[10] = {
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
						nodeId = 9,
						portId = "End"
					}
				}
			}
		},
		[11] = {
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
		[12] = {
			kind = 2,
			fields = {
				portCount = 15
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["1"] = {
					{
						nodeId = 68,
						portId = "In"
					}
				},
				["10"] = {
					{
						nodeId = 73,
						portId = "In"
					}
				},
				["11"] = {
					{
						nodeId = 56,
						portId = "In"
					}
				},
				["12"] = {
					{
						nodeId = 60,
						portId = "In"
					}
				},
				["13"] = {
					{
						nodeId = 63,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 19,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 20,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 22,
						portId = "In"
					}
				},
				["6"] = {
					{
						nodeId = 55,
						portId = "In"
					}
				},
				["7"] = {
					{
						nodeId = 27,
						portId = "In"
					}
				},
				["8"] = {
					{
						nodeId = 71,
						portId = "In"
					}
				},
				["9"] = {
					{
						nodeId = 70,
						portId = "In"
					}
				}
			}
		},
		[19] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.729,
					148.518,
					-368.035
				},
				rotationVInput = {
					24.08,
					92.486,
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
				cameraId = 91667273,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 21,
						portId = "In"
					}
				}
			}
		},
		[20] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_Env_Level_IOT_HudieGu_DreamFlower_GlowBall.prefab",
				postionVInput = {
					1066.69,
					148,
					-367.46
				}
			},
			fields = {
				playOne = false
			},
			flowIn = {
				In = 0
			}
		},
		[21] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				blendTimeVInput = 6,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.729,
					148.518,
					-368.035
				},
				rotationVInput = {
					24.08,
					88.877,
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
				cameraId = 91667358,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[22] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					288.831,
					0
				},
				targetPositionVInput = {
					1068.156,
					145.434,
					-368.444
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
		[24] = {
			kind = 19,
			inputs = {
				staticIdVInput = -1025904611,
				targetEulerAngleVInput = {
					0,
					264.272,
					0
				},
				targetPositionVInput = {
					1068.67,
					145.434,
					-367.63
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							time = 0,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							value = 0
						},
						{
							time = 1,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							value = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[27] = {
			kind = 15,
			inputs = {
				staticIdVInput = 2,
				lookAtEntityStaticIdVInput = -249689094
			},
			flowIn = {
				In = 0
			}
		},
		[29] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1025904611,
				lookAtEntityStaticIdVInput = -249689094
			},
			flowIn = {
				In = 0
			}
		},
		[51] = {
			kind = 19,
			inputs = {
				staticIdVInput = -1658492819,
				targetEulerAngleVInput = {
					0,
					301.478,
					0
				},
				targetPositionVInput = {
					1069.816,
					145.434,
					-369.405
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							time = 0,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							value = 0
						},
						{
							time = 1,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							value = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[53] = {
			kind = 19,
			inputs = {
				staticIdVInput = -611761137,
				targetEulerAngleVInput = {
					0,
					271.008,
					0
				},
				targetPositionVInput = {
					1070.114,
					145.434,
					-368.184
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							time = 0,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							value = 0
						},
						{
							time = 1,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							value = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[55] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020082,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					1066.686,
					147.681,
					-367.478
				}
			},
			fields = {
				entityId = -249689094,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[56] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5030097,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					1067.118,
					145.435,
					-371.341
				},
				rotationVInput = {
					0,
					231.4,
					0
				}
			},
			fields = {
				entityId = -594242424,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[57] = {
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
						nodeId = 4,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 58,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 61,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 62,
						portId = "In"
					}
				}
			}
		},
		[58] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1069.939,
					146.61,
					-371.341
				},
				rotationVInput = {
					18.204,
					271.324,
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
				cameraId = 91668615,
				visualizeDOF = false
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
		[59] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1069.939,
					146.61,
					-371.341
				},
				rotationVInput = {
					18.204,
					267.714,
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
				cameraId = 91668616,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[60] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020094,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					1065.89,
					145.435,
					-372.6
				},
				rotationVInput = {
					0,
					42.19,
					0
				}
			},
			fields = {
				entityId = -819602037,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[61] = {
			kind = 5,
			inputs = {
				staticIdVInput = -281173180,
				playableStateVInput = "Behav_EatStart",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020029,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Behav_EatStart",
					"Behav_EatLoop",
					"Behav_EatEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[62] = {
			kind = 5,
			inputs = {
				staticIdVInput = -819602037,
				playableStateVInput = "Behav_HappyStart",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020094,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[63] = {
			kind = 20,
			inputs = {
				isFadeInVInput = true,
				durationVInput = 0,
				staticIdVInput = 91639169
			},
			flowIn = {
				In = 0
			}
		},
		[64] = {
			kind = 22,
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
						nodeId = 12,
						portId = "In"
					}
				}
			}
		},
		[66] = {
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
						nodeId = 67,
						portId = "In"
					}
				}
			}
		},
		[67] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			}
		},
		[68] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020016,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					1070.83,
					145.434,
					-368.02
				},
				rotationVInput = {
					0,
					278.15,
					0
				}
			},
			fields = {
				entityId = -1025904611,
				ignoreGravity = false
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
						nodeId = 24,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 29,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 3,
						portId = "In"
					}
				}
			}
		},
		[70] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020034,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					1071.588,
					145.434,
					-368.827
				},
				rotationVInput = {
					0,
					277.644,
					0
				}
			},
			fields = {
				entityId = -611761137,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 53,
						portId = "In"
					}
				}
			}
		},
		[71] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020022,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					1073.13,
					145.434,
					-370.4
				},
				rotationVInput = {
					0,
					313.003,
					0
				}
			},
			fields = {
				entityId = -1658492819,
				ignoreGravity = false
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
		[73] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020029,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					1067.727,
					145.435,
					-370.808
				},
				rotationVInput = {
					0,
					231.4,
					0
				}
			},
			fields = {
				entityId = -281173180,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		}
	}
}
