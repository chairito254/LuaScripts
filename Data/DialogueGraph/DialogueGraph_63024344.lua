-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_63024344.lua

return {
	startNodeId = 1,
	dialogueId = 63024344,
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
						vlog = true,
						teamSpeech = true,
						quest = true,
						photo = true,
						petFertility = true,
						combat = true,
						chat = true,
						callFriends = true,
						multiPlayer = true,
						alert = true,
						petExchange = true,
						bubble = true,
						npc = true,
						petChat = true,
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
						nodeId = 0,
						portId = "End"
					}
				},
				Out = {
					{
						nodeId = 4,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 22,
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
			kind = 2,
			fields = {
				portCount = 8
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 49,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 6,
						portId = "Play"
					}
				},
				["3"] = {
					{
						nodeId = 7,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 81,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 45,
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
						nodeId = 60,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 31,
			inputs = {
				audioEventVInput = "BGM_Scene_BloomvilleView_FirstMeeting"
			},
			fields = {
				enableFadeIn = false,
				fadeOutTime = 0,
				fadeInTime = 0,
				enableFadeOut = false
			},
			flowIn = {
				Play = 0
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3304094,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -484332062,
				npcId = 400204,
				matchAudioDuration = true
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
				ShowFinOut = {
					{
						nodeId = 44,
						portId = "StopLip"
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
						nodeId = 9,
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
						nodeId = 14,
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
						nodeId = 13,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 41,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 43,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 11,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 2,
				durationVInput = 1,
				targetEulerAngleVInput = {
					0,
					85,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 12,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Daily_Overlook_Start",
				playStartLoopEndVInput = true,
				loopDurationVInput = 1
			},
			fields = {
				templateId = 4,
				processingTime = 2.2,
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				aniStateList = {
					"Daily_Overlook_Start",
					"Daily_Overlook_Loop",
					"Daily_Overlook_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -484332062,
				durationVInput = 1,
				targetEulerAngleVInput = {
					0,
					60,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 43,
				blendFuncVInput = "Linear",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-587.849,
					54.744,
					826.127
				},
				rotationVInput = {
					7.94,
					83.033,
					0
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91292151,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 3325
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
			kind = 3,
			inputs = {
				blendTimeVInput = 3,
				fovVInput = 46,
				blendFuncVInput = "Linear",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-588.966,
					55.639,
					828.192
				},
				rotationVInput = {
					2.784,
					88.534,
					0
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91292152,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 800
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 16,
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
				["2"] = {
					{
						nodeId = 19,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 35,
				blendFuncVInput = "Linear",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-555.49,
					52.914,
					837.01
				},
				rotationVInput = {
					344.22,
					24.592,
					0
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91293624,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 800
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 18,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 3,
				fovVInput = 35,
				blendFuncVInput = "Linear",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-555.349,
					52.914,
					836.938
				},
				rotationVInput = {
					344.392,
					27.858,
					0
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91293625,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 800
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 3304095,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -826559229,
				npcId = 400077,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 20,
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
						nodeId = 23,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 21,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 27,
				blendFuncVInput = "Linear",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-546.554,
					51.578,
					819.484
				},
				rotationVInput = {
					344.048,
					95.925,
					0
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91309959,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 800
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 22,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 4,
				fovVInput = 27,
				blendFuncVInput = "Linear",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-546.575,
					51.656,
					819.487
				},
				rotationVInput = {
					344.907,
					97.988,
					0
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91309957,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 800
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 3304096,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 3.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -484332062,
				npcId = 400204,
				matchAudioDuration = true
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
						nodeId = 25,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 27,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 27,
				blendFuncVInput = "Linear",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-455.383,
					66.078,
					754.156
				},
				rotationVInput = {
					22.881,
					60.173,
					359.286
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91297765,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 800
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
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 5,
				fovVInput = 27,
				blendFuncVInput = "Linear",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-455.383,
					66.078,
					754.156
				},
				rotationVInput = {
					19.959,
					63.478,
					359.3
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91297794,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 800
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3304097,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -484332062,
				npcId = 400204,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 28,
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
						nodeId = 29,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 31,
						portId = "In"
					}
				}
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
					-518.392,
					54.017,
					840.851
				},
				rotationVInput = {
					332.526,
					16.262,
					0.236
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91046495,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 800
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
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 6,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-518.184,
					54.404,
					841.565
				},
				rotationVInput = {
					332.011,
					16.26,
					0.238
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91046496,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 800
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3304098,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = 400204,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 32,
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
						nodeId = 33,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 34,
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
						nodeId = 35,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 38,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 40,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 36,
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
						nodeId = 37,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 0,
						portId = "End"
					}
				}
			}
		},
		{
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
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
						nodeId = 39,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 46,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-573.505,
					48.985,
					828.029
				},
				rotationVInput = {
					355.323,
					93.482,
					0
				}
			},
			fields = {
				fStop = 15,
				cameraId = 91365317,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 454,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 800
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0.67,
					84.996,
					359.33
				},
				targetPositionVInput = {
					-569.603,
					47.918,
					827.805
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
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
						nodeId = 42,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -76487011,
				staticIdVInput = -1730750753
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = -826559229,
				playableStateVInput = "Daily_Overlook_Start",
				playStartLoopEndVInput = true,
				loopDurationVInput = 999
			},
			fields = {
				templateId = 400077,
				processingTime = 0.267,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Daily_Overlook_Start",
					"Daily_Overlook_Loop",
					"Daily_Overlook_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 33,
			inputs = {
				facialEmotionVInput = "Smile",
				entityIdVInput = "-484332062"
			},
			fields = {
				noBlink = false,
				activePlayLip = true,
				activePlayEmotion = true
			},
			flowIn = {
				In = 0,
				StopLip = 1
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 400204,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-570.62,
					47.94,
					827.24
				},
				rotationVInput = {
					0,
					191.199,
					0
				}
			},
			fields = {
				entityId = -484332062,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 46,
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
						nodeId = 47,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 44,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 48,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = -484332062,
				playableStateVInput = "Talk_Lefthand"
			},
			fields = {
				templateId = 400204,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		{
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
						nodeId = 50,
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
						nodeId = 51,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 52,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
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
						nodeId = 53,
						portId = "In"
					}
				}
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
					-571.602,
					48.904,
					825.888
				},
				rotationVInput = {
					356.768,
					37.999,
					0
				}
			},
			fields = {
				fStop = 25,
				cameraId = 91291787,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 453,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 400
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 54,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-571.735,
					48.892,
					825.717
				},
				rotationVInput = {
					356.768,
					37.999,
					0
				}
			},
			fields = {
				fStop = 25,
				cameraId = 91291255,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 453,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 400
			},
			flowIn = {
				In = 0
			}
		},
		{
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
						nodeId = 56,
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
						nodeId = 57,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 58,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 14,
			inputs = {
				staticIdVInput = 89415699,
				targetPositionVInput = {
					-541.95,
					52.06,
					817.93
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 400292,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-540.129,
					51.591,
					817.779
				},
				rotationVInput = {
					0,
					56.2,
					0
				}
			},
			fields = {
				entityId = -1730750753,
				ignoreGravity = false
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
		{
			kind = 5,
			inputs = {
				speedVInput = 0.7,
				playableStateVInput = "Emotion_Applaud_Loop",
				playStartLoopEndVInput = true,
				loopDurationVInput = 999,
				staticIdVInput = -1730750753
			},
			fields = {
				templateId = 400292,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Emotion_Applaud_Loop",
					"Emotion_Applaud_Loop",
					"Emotion_Applaud_Loop"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 2,
			fields = {
				portCount = 8
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["1"] = {
					{
						nodeId = 61,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 69,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 79,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 66,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 68,
						portId = "In"
					}
				},
				["6"] = {
					{
						nodeId = 75,
						portId = "In"
					}
				},
				["7"] = {
					{
						nodeId = 77,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 400076,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-538.13,
					52.873,
					818.133
				},
				rotationVInput = {
					0.277,
					256,
					0.906
				}
			},
			fields = {
				entityId = -76487011,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 62,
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
						nodeId = 63,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 64,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 65,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -76487011,
				staticIdVInput = -1730750753
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 89415699,
				staticIdVInput = -76487011
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				speedVInput = 0.5,
				playableStateVInput = "Behav_LoveStart",
				playStartLoopEndVInput = true,
				loopDurationVInput = 999,
				staticIdVInput = -76487011
			},
			fields = {
				templateId = 400076,
				processingTime = 0.267,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Behav_LoveStart",
					"Behav_LoveLoop",
					"Behav_LoveEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 400311,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-448.851,
					63.902,
					756.178
				},
				rotationVInput = {
					0,
					275.684,
					0
				}
			},
			fields = {
				entityId = -2116861493,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 67,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = -2116861493,
				playableStateVInput = "IdleSpecial",
				playStartLoopEndVInput = true,
				loopDurationVInput = 999
			},
			fields = {
				templateId = 400311,
				processingTime = 0.267,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"IdleSpecial",
					"IdleSpecial",
					"IdleSpecial"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 400068,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-448.38,
					63.6,
					759.108
				},
				rotationVInput = {
					0,
					289.732,
					0
				}
			},
			fields = {
				entityId = -1743653907,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 400068,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-448.466,
					61.687,
					756.068
				},
				rotationVInput = {
					0,
					275.684,
					0
				}
			},
			fields = {
				entityId = -644250477,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 70,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 71,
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
						nodeId = 72,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 73,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_SleepLoop",
				staticIdVInput = -644250477,
				loopDurationVInput = 999
			},
			fields = {
				templateId = 400068,
				processingTime = 0.267,
				playAniType = 1,
				isLooping = true,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		{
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
						nodeId = 74,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 14,
			inputs = {
				staticIdVInput = -644250477,
				targetEulerAngleVInput = {
					0,
					275.684,
					0
				},
				targetPositionVInput = {
					-448.422,
					62.332,
					756.208
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 201405,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-552.187,
					53.868,
					841.001
				},
				rotationVInput = {
					0,
					187.844,
					0
				}
			},
			fields = {
				entityId = -1948599373,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 76,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				speedVInput = 0.8,
				playableStateVInput = "EnvBehav_StuckLoop",
				playStartLoopEndVInput = true,
				loopDurationVInput = 999,
				staticIdVInput = -1948599373
			},
			fields = {
				templateId = 400085,
				processingTime = 0.267,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"EnvBehav_StuckLoop",
					"EnvBehav_StuckLoop",
					"EnvBehav_StuckLoop"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 400085,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-553.689,
					53.374,
					840.672
				},
				rotationVInput = {
					0,
					160,
					0
				}
			},
			fields = {
				entityId = -2012806553,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 78,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_DoubtLoop",
				staticIdVInput = -2012806553,
				loopDurationVInput = 999
			},
			fields = {
				templateId = 400085,
				processingTime = 0.267,
				playAniType = 1,
				isLooping = true,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 400086,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-551.285,
					53.113,
					840.638
				},
				rotationVInput = {
					0,
					254.8,
					0
				}
			},
			fields = {
				entityId = -836958105,
				ignoreGravity = false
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
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Daily_Plant_Loop",
				staticIdVInput = -836958105,
				loopDurationVInput = 999
			},
			fields = {
				templateId = 400086,
				processingTime = 17.167,
				playAniType = 1,
				isLooping = true,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 2,
			fields = {
				portCount = 8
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
						nodeId = 83,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 400077,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-570.675,
					47.881,
					828.184
				},
				rotationVInput = {
					0,
					161,
					0
				}
			},
			fields = {
				entityId = -826559229,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0.277,
					202.991,
					0.906
				},
				targetPositionVInput = {
					-569.603,
					47.918,
					827.805
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			}
		}
	}
}
