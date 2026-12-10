-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91407864.lua

return {
	dialogueId = 91407864,
	schema = 1,
	startNodeId = 1,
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
					hideAllUI = true,
					disableSpaceFollow = true,
					applyStateConflict = true,
					toplogoComList = {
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
						petFertility = true,
						petExchange = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						portId = "In",
						nodeId = 58
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 40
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
		{
			kind = 13,
			valueIn = {
				npcIdVInput = {
					portId = "EntityIDs",
					nodeId = 30
				}
			},
			fields = {
				resetOrientation = true,
				reactPreset = 0,
				nodeMode = 1,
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
						portId = "In",
						nodeId = 76
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100204,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				npcStaticId = -237494945,
				anim = "Behav_HappyStart",
				activePanelAnim = false,
				duration = 6.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5070077,
				animCfg = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd",
					{
						[1] = true,
						[2] = 0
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
						nodeId = 6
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
						nodeId = 7
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 27
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 56100205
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
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100207,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -237494945,
				npcId = 5070077,
				activePanelAnim = false,
				duration = 8.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "0",
						nodeId = 9
					}
				}
			}
		},
		{
			kind = 30,
			fields = {
				portCount = 2,
				executeOnce = false
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100209,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -237494945,
				npcId = 0,
				activePanelAnim = false,
				duration = 7.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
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
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100210,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -237494945,
				npcId = 5070076,
				activePanelAnim = false,
				duration = 9.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100211,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -237494945,
				npcId = 5070077,
				activePanelAnim = false,
				duration = 4.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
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
				["0"] = {
					{
						portId = "In",
						nodeId = 14
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 24
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 22
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 26
					}
				},
				["4"] = {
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
				dialogueIdVInput = 56100213,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5070076,
				activePanelAnim = false,
				duration = 4.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 47
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100214,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 2,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				activePanelAnim = false,
				duration = 5.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 63
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100215,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				npcStaticId = 91414983,
				anim = "EnvBehav_Sad_Start",
				activePanelAnim = false,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5070076,
				animCfg = {
					"EnvBehav_Sad_Start",
					"EnvBehav_Sad_Loop",
					"EnvBehav_Sad_End",
					{
						[1] = true,
						[2] = 0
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
						nodeId = 50
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100216,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				activePanelAnim = false,
				duration = 3.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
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
				dialogueIdVInput = 56100217,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91414983,
				npcId = 5070076,
				activePanelAnim = false,
				duration = 3.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100218,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				activePanelAnim = false,
				duration = 6,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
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
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 56100226,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				activePanelAnim = false,
				duration = 7.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 21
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
						nodeId = 34
					}
				}
			}
		},
		[24] = {
			kind = 19,
			inputs = {
				staticIdVInput = -237494945,
				targetPositionVInput = {
					124.176,
					112.716,
					-1240.093
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							value = 0,
							outWeight = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0
						},
						{
							value = 1,
							outWeight = 0,
							weightedMode = 0,
							time = 1,
							inWeight = 0,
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
				Out = {
					{
						portId = "In",
						nodeId = 37
					}
				}
			}
		},
		[25] = {
			kind = 20,
			inputs = {
				isResetValueInput = true,
				staticIdVInput = -237494945
			},
			flowIn = {
				In = 0
			}
		},
		[26] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 10,
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0.1,
					0,
					0.5
				},
				positionVInput = {
					126.395,
					114.493,
					-1236.369
				},
				rotationVInput = {
					15.951,
					159.511,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91622771,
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
		[27] = {
			kind = 7,
			fields = {
				dialogueId = 56100206
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 28
					}
				}
			}
		},
		[28] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100208,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -237494945,
				npcId = 5070077,
				activePanelAnim = false,
				duration = 6.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "1",
						nodeId = 9
					}
				}
			}
		},
		[29] = {
			kind = 9,
			fields = {
				entityType = 0
			}
		},
		[30] = {
			kind = 41,
			valueIn = {
				["1EntityIDVInput"] = {
					portId = "EntityID",
					nodeId = 29
				},
				["2EntityIDVInput"] = {
					portId = "EntityID",
					nodeId = 31
				},
				["3EntityIDVInput"] = {
					portId = "EntityID",
					nodeId = 32
				}
			},
			fields = {
				portCount = 3
			}
		},
		[31] = {
			kind = 9,
			inputs = {
				staticIdVInput = -237494945
			},
			fields = {
				entityType = 4
			}
		},
		[32] = {
			kind = 9,
			inputs = {
				staticIdVInput = 91414983
			},
			fields = {
				entityType = 2
			}
		},
		[34] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					278.628,
					0
				},
				targetPositionVInput = {
					128.091,
					112.531,
					-1239.853
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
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
		[35] = {
			kind = 14,
			inputs = {
				targetEulerAngleVInput = {
					0,
					237.078,
					0
				},
				targetPositionVInput = {
					129.143,
					112.522,
					-1239.172
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 36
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
		[36] = {
			kind = 17,
			fields = {
				entityType = 1
			}
		},
		[37] = {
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
						portId = "In",
						nodeId = 25
					}
				}
			}
		},
		[38] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91414983,
				targetEulerAngleVInput = {
					0,
					106.063,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		[39] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					-177.518,
					0
				},
				targetPositionVInput = {
					128.091,
					112.531,
					-1239.853
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 67
					}
				}
			}
		},
		[40] = {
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
						portId = "In",
						nodeId = 41
					}
				}
			}
		},
		[41] = {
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
						portId = "In",
						nodeId = 42
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 72
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 68
					}
				}
			}
		},
		[42] = {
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
						portId = "In",
						nodeId = 43
					}
				}
			}
		},
		[43] = {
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
						portId = "In",
						nodeId = 5
					}
				}
			}
		},
		[44] = {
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
						nodeId = 4
					}
				}
			}
		},
		[45] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Story_HasPotGetFire"
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				templateId = 301,
				processingTime = 13.4
			},
			flowIn = {
				In = 0
			}
		},
		[46] = {
			kind = 91,
			inputs = {
				entityIdVInput = "2",
				durationVInput = 2,
				playTypeVInput = 1,
				presetNameVInput = "PM_Eff_Env_LVWater_Heartfire_Glow"
			},
			flowIn = {
				In = 0
			}
		},
		[47] = {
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
						portId = "In",
						nodeId = 15
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 45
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
						nodeId = 61
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 69
					}
				}
			}
		},
		[49] = {
			kind = 4,
			fields = {
				delayTime = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 46
					}
				}
			}
		},
		[50] = {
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
						portId = "In",
						nodeId = 17
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 51
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 52
					}
				}
			}
		},
		[51] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 10,
				fovVInput = 26,
				cameraMovementTypeVInput = 1,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					126.318,
					113.795,
					-1238.115
				},
				rotationVInput = {
					4.125,
					139.435,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91652504,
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
		[52] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = 2,
				playableStateVInput = "Emotion_Firm_Start"
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				processingTime = 0.933,
				templateId = 301,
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
						portId = "In",
						nodeId = 18
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 54
					}
				}
			}
		},
		[54] = {
			kind = 3,
			inputs = {
				fovVInput = 26,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					129.205,
					114.11,
					-1239.198
				},
				rotationVInput = {
					18.839,
					250.543,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91652528,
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
		[55] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 8,
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.5
				},
				positionVInput = {
					125.459,
					113.395,
					-1236.2
				},
				rotationVInput = {
					357.525,
					142.873,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91652530,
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
		[56] = {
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
						portId = "In",
						nodeId = 19
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 55
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 59
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 60
					}
				}
			}
		},
		[57] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[58] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					146.963,
					0
				},
				targetPositionVInput = {
					128.091,
					112.531,
					-1239.853
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "End",
						nodeId = 57
					}
				}
			}
		},
		[59] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					146.963,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		[60] = {
			kind = 28,
			inputs = {
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[61] = {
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
						portId = "1",
						nodeId = 62
					}
				}
			}
		},
		[62] = {
			kind = 35,
			fields = {
				maxAwaitTime = -1,
				portCount = 2
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 74
					}
				}
			}
		},
		[63] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "0",
						nodeId = 62
					}
				}
			}
		},
		[64] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5070104,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					125.262,
					114.587,
					-1238.354
				},
				rotationVInput = {
					0,
					146.54,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1126607919
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 65
					}
				}
			}
		},
		[65] = {
			kind = 19,
			inputs = {
				moveTypeVInput = 0,
				durationVInput = 5,
				moveModeVInput = 1,
				faceMoveDirectionVInput = false,
				targetEulerAngleVInput = {
					0,
					148.101,
					0
				},
				targetPositionVInput = {
					128.091,
					113.531,
					-1239.853
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 64
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							value = 0,
							outWeight = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0
						},
						{
							value = 1,
							outWeight = 0,
							weightedMode = 0,
							time = 1,
							inWeight = 0,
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
						portId = "In",
						nodeId = 66
					}
				}
			}
		},
		[66] = {
			kind = 20,
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 64
				}
			},
			flowIn = {
				In = 0
			}
		},
		[67] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91412379,
				targetEulerAngleVInput = {
					0,
					20.82,
					0
				},
				targetPositionVInput = {
					128,
					112.54,
					-1241.22
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 70
					}
				}
			}
		},
		[68] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5070105,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					128.091,
					111.744,
					-1239.853
				},
				rotationVInput = {
					0,
					278.628,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1977571960
			},
			flowIn = {
				In = 0
			}
		},
		[69] = {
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
						portId = "In",
						nodeId = 64
					}
				}
			}
		},
		[70] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91414983,
				targetEulerAngleVInput = {
					0,
					146.364,
					0
				},
				targetPositionVInput = {
					127.031,
					112.559,
					-1239.679
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 44
					}
				}
			}
		},
		[71] = {
			kind = 16,
			inputs = {
				slotParamVInput = 1103810001,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					128,
					112.54,
					-1241.22
				},
				rotationVInput = {
					0,
					20.82,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -237494945
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 39
					}
				}
			}
		},
		[72] = {
			kind = 20,
			inputs = {
				isResetValueInput = true,
				staticIdVInput = 91412379
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		[74] = {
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
						nodeId = 16
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 75
					}
				}
			}
		},
		[75] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91414983
			},
			flowIn = {
				In = 0
			}
		},
		[76] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					-177.518,
					0
				},
				targetPositionVInput = {
					128.091,
					112.531,
					-1239.853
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
