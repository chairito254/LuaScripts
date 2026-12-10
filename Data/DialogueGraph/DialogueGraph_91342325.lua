-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91342325.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91342325,
	nodes = {
		{
			kind = 8,
			flowOut = {
				Start = {
					{
						nodeId = 183,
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
						nodeId = 3,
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
						nodeId = 182,
						portId = "End"
					}
				},
				Out = {
					{
						nodeId = 5,
						portId = "In"
					}
				}
			}
		},
		[5] = {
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
						nodeId = 46,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 160,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 159,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 161,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 162,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 164,
						portId = "In"
					}
				},
				["6"] = {
					{
						nodeId = 165,
						portId = "In"
					}
				},
				["7"] = {
					{
						nodeId = 168,
						portId = "In"
					}
				},
				["8"] = {
					{
						nodeId = 169,
						portId = "In"
					}
				}
			}
		},
		[7] = {
			kind = 35,
			fields = {
				portCount = 5,
				maxAwaitTime = -1
			},
			flowIn = {
				["0"] = 0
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
		[8] = {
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
						nodeId = 9,
						portId = "In"
					}
				}
			}
		},
		[9] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002140,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.75,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 173,
						portId = "In"
					}
				}
			}
		},
		[10] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002141,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 175,
						portId = "In"
					}
				}
			}
		},
		[11] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002142,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 179,
						portId = "In"
					}
				}
			}
		},
		[12] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002143,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002144,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 48,
						portId = "In"
					}
				}
			}
		},
		[14] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002145,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.5,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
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
				}
			}
		},
		[46] = {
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
						nodeId = 7,
						portId = "0"
					}
				}
			}
		},
		[47] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[48] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 14,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 156,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 158,
						portId = "In"
					}
				}
			}
		},
		[50] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 51,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 154,
						portId = "In"
					}
				}
			}
		},
		[51] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002160,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 8.12,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 52,
						portId = "In"
					}
				}
			}
		},
		[52] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002161,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 53,
						portId = "In"
					}
				}
			}
		},
		[53] = {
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
						nodeId = 54,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 152,
						portId = "In"
					}
				}
			}
		},
		[54] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002162,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 55,
						portId = "In"
					}
				}
			}
		},
		[55] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002163,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 56,
						portId = "In"
					}
				}
			}
		},
		[56] = {
			kind = 2,
			fields = {
				portCount = 7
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
				},
				["1"] = {
					{
						nodeId = 150,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 149,
						portId = "In"
					}
				}
			}
		},
		[57] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002164,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2.75,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 58,
						portId = "In"
					}
				}
			}
		},
		[58] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 61,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 59,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 142,
						portId = "In"
					}
				}
			}
		},
		[59] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					644.35,
					118.741,
					-202.653
				},
				rotationVInput = {
					3.301,
					322.303,
					0
				}
			},
			fields = {
				fStop = 5.92,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 586
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 60,
						portId = "In"
					}
				}
			}
		},
		[60] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 7.4,
				blendFuncVInput = "EaseOut",
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					644.35,
					118.741,
					-202.653
				},
				rotationVInput = {
					3.129,
					316.459,
					0
				}
			},
			fields = {
				fStop = 5.92,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 586
			},
			flowIn = {
				In = 0
			}
		},
		[61] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002165,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 62,
						portId = "In"
					}
				}
			}
		},
		[62] = {
			kind = 2,
			fields = {
				portCount = 7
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
						nodeId = 140,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 139,
						portId = "In"
					}
				}
			}
		},
		[63] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002166,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.12,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 184,
						portId = "In"
					}
				}
			}
		},
		[64] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 138,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 66,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 68,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 70,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 72,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 136,
						portId = "In"
					}
				}
			}
		},
		[66] = {
			kind = 26,
			inputs = {
				staticIdVInput = -284861847,
				targetEulerAngleVInput = {
					0,
					-17,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 67,
						portId = "In"
					}
				}
			}
		},
		[67] = {
			kind = 19,
			inputs = {
				staticIdVInput = -284861847,
				targetPositionVInput = {
					635.366,
					116.491,
					-192.193
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inWeight = 0,
							time = 0,
							weightedMode = 0,
							outWeight = 0,
							value = 0,
							outTangent = 1,
							inTangent = 0
						},
						{
							inWeight = 0,
							time = 1,
							weightedMode = 0,
							outWeight = 0,
							value = 1,
							outTangent = 0,
							inTangent = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[68] = {
			kind = 4,
			fields = {
				delayTime = 2.5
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
		[69] = {
			kind = 20,
			inputs = {
				staticIdVInput = -2109435126
			},
			flowIn = {
				In = 0
			}
		},
		[70] = {
			kind = 4,
			fields = {
				delayTime = 8
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 71,
						portId = "In"
					}
				}
			}
		},
		[71] = {
			kind = 20,
			inputs = {
				staticIdVInput = -284861847
			},
			flowIn = {
				In = 0
			}
		},
		[72] = {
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
						nodeId = 73,
						portId = "In"
					}
				}
			}
		},
		[73] = {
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
						nodeId = 74,
						portId = "In"
					}
				}
			}
		},
		[74] = {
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
						nodeId = 75,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 133,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 134,
						portId = "In"
					}
				}
			}
		},
		[75] = {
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
						nodeId = 76,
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
				Out = {
					{
						nodeId = 77,
						portId = "In"
					}
				}
			}
		},
		[77] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 78,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 132,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 129,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 130,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 131,
						portId = "In"
					}
				}
			}
		},
		[78] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002180,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 79,
						portId = "In"
					}
				}
			}
		},
		[79] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002181,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.38,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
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
		[80] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 82,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 81,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 128,
						portId = "In"
					}
				}
			}
		},
		[81] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					-0.1,
					0
				},
				positionVInput = {
					641.339,
					117.735,
					-193.825
				},
				rotationVInput = {
					358.953,
					137.778,
					0
				}
			},
			fields = {
				fStop = 15.45,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 146,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 166.8
			},
			flowIn = {
				In = 0
			}
		},
		[82] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002182,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 7,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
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
				}
			}
		},
		[83] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 84,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 126,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 127,
						portId = "In"
					}
				}
			}
		},
		[84] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002183,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 85,
						portId = "In"
					}
				}
			}
		},
		[85] = {
			kind = 2,
			fields = {
				portCount = 7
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
						nodeId = 124,
						portId = "In"
					}
				}
			}
		},
		[86] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002184,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 87,
						portId = "In"
					}
				}
			}
		},
		[87] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002185,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 88,
						portId = "In"
					}
				}
			}
		},
		[88] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 89,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 123,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 122,
						portId = "In"
					}
				}
			}
		},
		[89] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002186,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 9,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 90,
						portId = "In"
					}
				}
			}
		},
		[90] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002187,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 7.25,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 91,
						portId = "In"
					}
				}
			}
		},
		[91] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 92,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 120,
						portId = "In"
					}
				}
			}
		},
		[92] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002188,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 93,
						portId = "In"
					}
				}
			}
		},
		[93] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002189,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 8.38,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 94,
						portId = "In"
					}
				}
			}
		},
		[94] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 95,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 117,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 118,
						portId = "In"
					}
				}
			}
		},
		[95] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002190,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 96,
						portId = "In"
					}
				}
			}
		},
		[96] = {
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 97,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 114,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 116,
						portId = "In"
					}
				}
			}
		},
		[97] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002191,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.38,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 98,
						portId = "In"
					}
				}
			}
		},
		[98] = {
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
						nodeId = 99,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 113,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 112,
						portId = "In"
					}
				}
			}
		},
		[99] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002192,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 100,
						portId = "In"
					}
				}
			}
		},
		[100] = {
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
						nodeId = 101,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 109,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 110,
						portId = "In"
					}
				}
			}
		},
		[101] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002193,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 102,
						portId = "In"
					}
				}
			}
		},
		[102] = {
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
						nodeId = 103,
						portId = "In"
					}
				}
			}
		},
		[103] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 104,
						portId = "In"
					}
				}
			}
		},
		[104] = {
			kind = 10,
			inputs = {
				enablePlayerMoveVInput = false,
				showTopLogoVInput = false,
				showAllUIVInput = false,
				resumeNearbyMonsterAIVInput = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 105,
						portId = "In"
					}
				}
			}
		},
		[105] = {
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
						nodeId = 106,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 108,
						portId = "In"
					}
				}
			}
		},
		[106] = {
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
						nodeId = 107,
						portId = "In"
					}
				}
			}
		},
		[107] = {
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
						nodeId = 47,
						portId = "End"
					}
				}
			}
		},
		[108] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[109] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1641634972,
				playableStateVInput = "EnvBehav_Confused"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020022,
				processingTime = 3.733,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[110] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 25,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					-0.2,
					0.1,
					0
				},
				positionVInput = {
					641.909,
					117.5,
					-195.303
				},
				rotationVInput = {
					11.501,
					17.973,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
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
				blendTimeVInput = 0.3,
				blendFuncVInput = "EaseOut",
				fovVInput = 23,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					-0.2,
					0.1,
					0
				},
				positionVInput = {
					641.909,
					117.5,
					-195.303
				},
				rotationVInput = {
					11.501,
					17.973,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[112] = {
			kind = 33,
			inputs = {
				facialEmotionVInput = "Confused"
			},
			fields = {
				noBlink = false,
				activePlayLip = false,
				activePlayEmotion = true
			},
			flowIn = {
				In = 0
			}
		},
		[113] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					-0.1,
					0
				},
				positionVInput = {
					641.339,
					117.735,
					-193.825
				},
				rotationVInput = {
					358.953,
					137.778,
					0
				}
			},
			fields = {
				fStop = 15.45,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 146,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 166.8
			},
			flowIn = {
				In = 0
			}
		},
		[114] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					641.357,
					118.31,
					-196.096
				},
				rotationVInput = {
					21.47,
					37.74,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 115,
						portId = "In"
					}
				}
			}
		},
		[115] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 4.9,
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					641.357,
					118.31,
					-196.096
				},
				rotationVInput = {
					21.642,
					35.333,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[116] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Confused_Start",
				staticIdVInput = 2,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 4,
				processingTime = 6,
				playAniType = 1,
				aniStateList = {
					"Emotion_Confused_Start",
					"Emotion_Confused_Loop",
					"Emotion_Confused_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[117] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1641634972,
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
		[118] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 25,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					-0.2,
					0.1,
					0
				},
				positionVInput = {
					641.909,
					117.5,
					-195.303
				},
				rotationVInput = {
					11.501,
					17.973,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 119,
						portId = "In"
					}
				}
			}
		},
		[119] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 0.3,
				blendFuncVInput = "EaseOut",
				fovVInput = 23,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					-0.2,
					0.1,
					0
				},
				positionVInput = {
					641.909,
					117.5,
					-195.303
				},
				rotationVInput = {
					11.501,
					17.973,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[120] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					637.497,
					118.325,
					-201.684
				},
				rotationVInput = {
					3.25,
					39.011,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 121,
						portId = "In"
					}
				}
			}
		},
		[121] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 14.2,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					637.543,
					119.724,
					-201.629
				},
				rotationVInput = {
					1.015,
					39.355,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[122] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Story_Introduce"
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 4,
				processingTime = 6,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[123] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					-0.1,
					0
				},
				positionVInput = {
					641.339,
					117.735,
					-193.825
				},
				rotationVInput = {
					358.953,
					137.778,
					0
				}
			},
			fields = {
				fStop = 15.45,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 146,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 166.8
			},
			flowIn = {
				In = 0
			}
		},
		[124] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					641.357,
					118.31,
					-196.096
				},
				rotationVInput = {
					21.47,
					37.74,
					0
				}
			},
			fields = {
				fStop = 13.36,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 140,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 448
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
				blendTimeVInput = 4.9,
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					641.357,
					118.31,
					-196.096
				},
				rotationVInput = {
					21.642,
					35.333,
					0
				}
			},
			fields = {
				fStop = 13.36,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 140,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 448
			},
			flowIn = {
				In = 0
			}
		},
		[126] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					-0.2,
					0
				},
				positionVInput = {
					641.909,
					117.735,
					-195.303
				},
				rotationVInput = {
					11.501,
					17.973,
					0
				}
			},
			fields = {
				fStop = 10.94,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 248,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 531
			},
			flowIn = {
				In = 0
			}
		},
		[127] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1641634972,
				playableStateVInput = "EnvBehav_Confused"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020022,
				processingTime = 3.733,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[128] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Story_Introduce"
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 4,
				processingTime = 6,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[129] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[130] = {
			kind = 15,
			inputs = {
				staticIdVInput = 2,
				lookAtEntityStaticIdVInput = -1641634972
			},
			flowIn = {
				In = 0
			}
		},
		[131] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1641634972,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[132] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1641634972,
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
		[133] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1641634972,
				targetEulerAngleVInput = {
					0,
					-180,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		[134] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					641.357,
					118.31,
					-196.096
				},
				rotationVInput = {
					21.47,
					37.74,
					0
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 178,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 503
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 135,
						portId = "In"
					}
				}
			}
		},
		[135] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 4.9,
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					641.357,
					118.31,
					-196.096
				},
				rotationVInput = {
					21.642,
					35.333,
					0
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 178,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 503
			},
			flowIn = {
				In = 0
			}
		},
		[136] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					651.47,
					124.111,
					-200.681
				},
				rotationVInput = {
					29.721,
					296.67,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 778
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 137,
						portId = "In"
					}
				}
			}
		},
		[137] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 7.4,
				blendFuncVInput = "EaseOut",
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					651.47,
					124.111,
					-200.681
				},
				rotationVInput = {
					27.486,
					295.639,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 778
			},
			flowIn = {
				In = 0
			}
		},
		[138] = {
			kind = 19,
			inputs = {
				staticIdVInput = -2109435126,
				targetPositionVInput = {
					635.366,
					116.491,
					-192.193
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inWeight = 0,
							time = 0,
							weightedMode = 0,
							outWeight = 0,
							value = 0,
							outTangent = 1,
							inTangent = 0
						},
						{
							inWeight = 0,
							time = 1,
							weightedMode = 0,
							outWeight = 0,
							value = 1,
							outTangent = 0,
							inTangent = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[139] = {
			kind = 15,
			inputs = {
				staticIdVInput = -284861847,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[140] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementExpVInput = 6,
				cameraMovementTimeVInput = 6,
				cameraMovementVectorVInput = {
					-0.2,
					0,
					0
				},
				positionVInput = {
					641.922,
					117.779,
					-196.249
				},
				rotationVInput = {
					350.874,
					288.831,
					0
				}
			},
			fields = {
				fStop = 9.18,
				cameraId = 91692978,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 152,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 160.7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 141,
						portId = "In"
					}
				}
			}
		},
		[141] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 9.8,
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementExpVInput = 6,
				cameraMovementTimeVInput = 6,
				cameraMovementVectorVInput = {
					-0.2,
					0,
					0
				},
				positionVInput = {
					641.934,
					117.779,
					-196.242
				},
				rotationVInput = {
					350.874,
					292.269,
					0
				}
			},
			fields = {
				fStop = 9.18,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 152,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 160.7
			},
			flowIn = {
				In = 0
			}
		},
		[142] = {
			kind = 14,
			inputs = {
				staticIdVInput = -188642131,
				targetEulerAngleVInput = {
					0,
					91.114,
					0
				},
				targetPositionVInput = {
					629.593,
					114.299,
					-193.054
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
						nodeId = 143,
						portId = "In"
					}
				}
			}
		},
		[143] = {
			kind = 19,
			inputs = {
				staticIdVInput = -188642131,
				moveTypeVInput = 2,
				targetEulerAngleVInput = {
					0,
					106.85,
					0
				},
				targetPositionVInput = {
					634.313,
					116.618,
					-192.801
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inWeight = 0,
							time = 0,
							weightedMode = 0,
							outWeight = 0,
							value = 0,
							outTangent = 1,
							inTangent = 0
						},
						{
							inWeight = 0,
							time = 1,
							weightedMode = 0,
							outWeight = 0,
							value = 1,
							outTangent = 0,
							inTangent = 1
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
						nodeId = 144,
						portId = "In"
					}
				}
			}
		},
		[144] = {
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
						nodeId = 147,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 145,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 146,
						portId = "In"
					}
				}
			}
		},
		[145] = {
			kind = 15,
			inputs = {
				staticIdVInput = -284861847,
				lookAtEntityStaticIdVInput = -188642131
			},
			flowIn = {
				In = 0
			}
		},
		[146] = {
			kind = 15,
			inputs = {
				staticIdVInput = 2,
				lookAtEntityStaticIdVInput = -188642131
			},
			flowIn = {
				In = 0
			}
		},
		[147] = {
			kind = 26,
			inputs = {
				staticIdVInput = -188642131,
				targetEulerAngleVInput = {
					0,
					115,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 148,
						portId = "In"
					}
				}
			}
		},
		[148] = {
			kind = 5,
			inputs = {
				staticIdVInput = -188642131,
				playableStateVInput = "Story_Greet"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5220049,
				processingTime = 2.833,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[149] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1641634972,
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
		[150] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					640.51,
					117.371,
					-194.529
				},
				rotationVInput = {
					3.594,
					68.404,
					0
				}
			},
			fields = {
				fStop = 16.78,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 121,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 146
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 151,
						portId = "In"
					}
				}
			}
		},
		[151] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 0.3,
				blendFuncVInput = "EaseOut",
				fovVInput = 25,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					640.51,
					117.371,
					-194.529
				},
				rotationVInput = {
					3.594,
					68.404,
					0
				}
			},
			fields = {
				fStop = 16.78,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 121,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 146
			},
			flowIn = {
				In = 0
			}
		},
		[152] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					637.497,
					118.325,
					-201.684
				},
				rotationVInput = {
					3.25,
					39.011,
					0
				}
			},
			fields = {
				fStop = 3,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 492,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 938
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 153,
						portId = "In"
					}
				}
			}
		},
		[153] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 14.2,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					637.543,
					119.724,
					-201.629
				},
				rotationVInput = {
					1.015,
					39.355,
					0
				}
			},
			fields = {
				fStop = 6.42,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 449,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 5076
			},
			flowIn = {
				In = 0
			}
		},
		[154] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					644.448,
					117.605,
					-194.677
				},
				rotationVInput = {
					355.859,
					255.141,
					0
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91692609,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 174,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 806
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 155,
						portId = "In"
					}
				}
			}
		},
		[155] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10.8,
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					644.545,
					117.605,
					-195.042
				},
				rotationVInput = {
					355.859,
					255.141,
					0
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 174,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 806
			},
			flowIn = {
				In = 0
			}
		},
		[156] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 26,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					642.04,
					117.78,
					-196.246
				},
				rotationVInput = {
					1.531,
					19.244,
					0
				}
			},
			fields = {
				fStop = 21.63,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 139,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 117
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 157,
						portId = "In"
					}
				}
			}
		},
		[157] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 0.3,
				blendFuncVInput = "EaseOut",
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					642.04,
					117.78,
					-196.246
				},
				rotationVInput = {
					1.531,
					19.244,
					0
				}
			},
			fields = {
				fStop = 13.27,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 90,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 117
			},
			flowIn = {
				In = 0
			}
		},
		[158] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Shrug",
				staticIdVInput = 2,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 4,
				processingTime = 0,
				playAniType = 1,
				aniStateList = {
					"Talk_Shrug",
					"Talk_Shrug",
					"Talk_Shrug"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[159] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020022,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					642.458,
					116.526,
					-193.808
				},
				rotationVInput = {
					0,
					248.584,
					0
				}
			},
			fields = {
				entityId = -1641634972,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			}
		},
		[160] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020023,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					640.433,
					116.636,
					-195.781
				},
				rotationVInput = {
					359.142,
					73.916,
					359.534
				}
			},
			fields = {
				entityId = -284861847,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 174,
						portId = "In"
					}
				}
			}
		},
		[161] = {
			kind = 16,
			inputs = {
				slotParamVInput = 1110144,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					639.62,
					116.508,
					-193.579
				},
				rotationVInput = {
					1.463,
					121.171,
					1.76
				}
			},
			fields = {
				entityId = -2109435126,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[162] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					263.689,
					0
				},
				targetPositionVInput = {
					642.518,
					116.489,
					-195.086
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
		[164] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5220049,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					706.636,
					126.761,
					-82.805
				},
				rotationVInput = {
					0,
					337.542,
					0
				}
			},
			fields = {
				entityId = -188642131,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[165] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					644.448,
					117.605,
					-194.677
				},
				rotationVInput = {
					355.859,
					255.141,
					0
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 174,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 806
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 166,
						portId = "In"
					}
				}
			}
		},
		[166] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10.8,
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					644.545,
					117.605,
					-195.042
				},
				rotationVInput = {
					355.859,
					255.141,
					0
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 174,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 806
			},
			flowIn = {
				In = 0
			}
		},
		[168] = {
			kind = 15,
			inputs = {
				staticIdVInput = -284861847,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[169] = {
			kind = 15,
			inputs = {
				staticIdVInput = 2,
				lookAtEntityStaticIdVInput = -284861847
			},
			flowIn = {
				In = 0
			}
		},
		[170] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 26,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					642.04,
					117.78,
					-196.246
				},
				rotationVInput = {
					1.531,
					19.244,
					0
				}
			},
			fields = {
				fStop = 21.63,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 139,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 117
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 171,
						portId = "In"
					}
				}
			}
		},
		[171] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 0.3,
				blendFuncVInput = "EaseOut",
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					642.04,
					117.78,
					-196.246
				},
				rotationVInput = {
					1.531,
					19.244,
					0
				}
			},
			fields = {
				fStop = 13.27,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 90,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 117
			},
			flowIn = {
				In = 0
			}
		},
		[173] = {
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
						nodeId = 10,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 170,
						portId = "In"
					}
				}
			}
		},
		[174] = {
			kind = 5,
			inputs = {
				staticIdVInput = -284861847,
				playableStateVInput = "Story_Shrug"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020023,
				processingTime = 4.833,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[175] = {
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
						nodeId = 11,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 176,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 178,
						portId = "In"
					}
				}
			}
		},
		[176] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementExpVInput = 6,
				cameraMovementTimeVInput = 6,
				cameraMovementVectorVInput = {
					-0.2,
					0,
					0
				},
				positionVInput = {
					641.922,
					117.779,
					-196.249
				},
				rotationVInput = {
					350.874,
					288.831,
					0
				}
			},
			fields = {
				fStop = 9.18,
				cameraId = 91693081,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 152,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 160.7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 177,
						portId = "In"
					}
				}
			}
		},
		[177] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 9.8,
				blendFuncVInput = "EaseOut",
				fovVInput = 28,
				cameraMovementExpVInput = 6,
				cameraMovementTimeVInput = 6,
				cameraMovementVectorVInput = {
					-0.2,
					0,
					0
				},
				positionVInput = {
					641.934,
					117.779,
					-196.242
				},
				rotationVInput = {
					350.874,
					292.269,
					0
				}
			},
			fields = {
				fStop = 9.18,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 152,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 160.7
			},
			flowIn = {
				In = 0
			}
		},
		[178] = {
			kind = 5,
			inputs = {
				staticIdVInput = -284861847,
				playableStateVInput = "Story_Give"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020023,
				processingTime = 8.667,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[179] = {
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
						nodeId = 12,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 180,
						portId = "In"
					}
				}
			}
		},
		[180] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "EaseOut",
				fovVInput = 35,
				cameraMovementExpVInput = 6,
				cameraMovementTimeVInput = 6,
				cameraMovementVectorVInput = {
					-0.2,
					0,
					0
				},
				positionVInput = {
					649.644,
					118.252,
					-199.279
				},
				rotationVInput = {
					357.499,
					285.769,
					0
				}
			},
			fields = {
				fStop = 9.18,
				cameraId = 91693083,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 152,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 414
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 181,
						portId = "In"
					}
				}
			}
		},
		[181] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 9.3,
				blendFuncVInput = "EaseOut",
				fovVInput = 35,
				cameraMovementExpVInput = 6,
				cameraMovementTimeVInput = 6,
				cameraMovementVectorVInput = {
					-0.2,
					0,
					0
				},
				positionVInput = {
					649.667,
					118.808,
					-199.286
				},
				rotationVInput = {
					356.467,
					285.941,
					0
				}
			},
			fields = {
				fStop = 9.18,
				cameraId = 91693085,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 152,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 414
			},
			flowIn = {
				In = 0
			}
		},
		[182] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[183] = {
			kind = 22,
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
		[184] = {
			kind = 12,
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
		}
	}
}
