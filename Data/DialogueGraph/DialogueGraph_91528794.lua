-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91528794.lua

return {
	dialogueId = 91528794,
	schema = 1,
	startNodeId = 2,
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
						nodeId = 3
					}
				}
			}
		},
		{
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					blockCameraZoom = true,
					toplogoComList = {
						battleRoom = true,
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
						callFriends = true,
						bubble = true,
						alert = true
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
						nodeId = 1
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 4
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
						nodeId = 5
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
						portId = "In",
						nodeId = 6
					}
				}
			}
		},
		{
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
						portId = "In",
						nodeId = 9
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 7
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 38
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 40
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 8
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 42
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5190016,
				positionVInput = {
					-84.562,
					189.199,
					1008.142
				},
				rotationVInput = {
					0,
					150.522,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1192430233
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
					0,
					15.988,
					0
				},
				targetPositionVInput = {
					-85.151,
					189.203,
					1005.752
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
						nodeId = 10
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
			},
			flowOut = {
				DirectOut = {
					{
						portId = "In",
						nodeId = 11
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
						portId = "In",
						nodeId = 12
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 35
					}
				},
				["2"] = {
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
				dialogueIdVInput = 6208102,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				activePanelAnim = false,
				animInName = "UI_Ani_Dialogue_Show",
				duration = 6.62,
				matchAudioDuration = true,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0,
				blackScreenIntervalTime = 2,
				npcId = -1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false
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
				portCount = 2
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
				dialogueIdVInput = 6208103,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				activePanelAnim = false,
				animInName = "UI_Ani_Dialogue_Show",
				duration = 2,
				matchAudioDuration = true,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0,
				blackScreenIntervalTime = 2,
				npcId = 5190016,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false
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
						nodeId = 16
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 34
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 5190016,
				dialogueIdVInput = 6208104,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				activePanelAnim = false,
				animInName = "UI_Ani_Dialogue_Show",
				duration = 2,
				matchAudioDuration = true,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0,
				blackScreenIntervalTime = 2,
				npcId = 5190015,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false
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
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 5190015,
				dialogueIdVInput = 6208105,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				activePanelAnim = false,
				animInName = "UI_Ani_Dialogue_Show",
				duration = 2,
				matchAudioDuration = true,
				npcStaticId = -1192430233,
				portCount = 1,
				skipTime = 0,
				blackScreenIntervalTime = 2,
				npcId = -1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false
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
						nodeId = 19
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
			kind = 1,
			inputs = {
				lookAtIdVInput = 5190016,
				dialogueIdVInput = 6208106,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				activePanelAnim = false,
				animInName = "UI_Ani_Dialogue_Show",
				duration = 10.5,
				matchAudioDuration = true,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0,
				blackScreenIntervalTime = 2,
				npcId = 5190015,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false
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
						nodeId = 21
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 31
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 5190015,
				dialogueIdVInput = 6208107,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				activePanelAnim = false,
				animInName = "UI_Ani_Dialogue_Show",
				duration = 2,
				matchAudioDuration = true,
				npcStaticId = -1192430233,
				portCount = 1,
				skipTime = 0,
				blackScreenIntervalTime = 2,
				npcId = 5190016,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 22
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 5190016,
				dialogueIdVInput = 6208108,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				activePanelAnim = false,
				animInName = "UI_Ani_Dialogue_Show",
				duration = 11.62,
				matchAudioDuration = true,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0,
				blackScreenIntervalTime = 2,
				npcId = 5190015,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 23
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
						nodeId = 24
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 29
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 5190016,
				dialogueIdVInput = 6208109,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				activePanelAnim = false,
				animInName = "UI_Ani_Dialogue_Show",
				duration = 12,
				matchAudioDuration = true,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0,
				blackScreenIntervalTime = 2,
				npcId = 5190015,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 25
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
						portId = "In",
						nodeId = 26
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
						portId = "In",
						nodeId = 27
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
						portId = "In",
						nodeId = 28
					}
				}
			}
		},
		{
			kind = 23,
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						portId = "End",
						nodeId = 0
					}
				}
			}
		},
		{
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
						portId = "In",
						nodeId = 30
					}
				}
			}
		},
		{
			kind = 15,
			inputs = {
				staticIdVInput = -2054559206,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_DoubtStart",
				playStartLoopEndVInput = true,
				staticIdVInput = -1192430233
			},
			fields = {
				entityType = 2,
				templateId = 5190016,
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Behav_DoubtStart",
					"Behav_DoubtLoop",
					"Behav_DoubtEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-84.521,
					190.117,
					1005.521
				},
				rotationVInput = {
					9.677,
					343.114,
					-0.002
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91628163,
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
						portId = "In",
						nodeId = 33
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 37,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-84.399,
					190.323,
					1005.128
				},
				rotationVInput = {
					11.568,
					342.254,
					-0.002
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91628162,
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
		{
			kind = 26,
			inputs = {
				staticIdVInput = -1192430233,
				targetEulerAngleVInput = {
					0,
					197.773,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = -1192430233,
				playableStateVInput = "Skill_Bullet01"
			},
			fields = {
				entityType = 2,
				templateId = 5190016,
				processingTime = 1.9,
				playAniType = 1,
				isLooping = false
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
						portId = "In",
						nodeId = 37
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Squat_Start",
				playStartLoopEndVInput = true,
				loopDurationVInput = 99
			},
			fields = {
				entityType = 2,
				templateId = 5190015,
				processingTime = 1.7,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Squat_Start",
					"Squat_Loop",
					"Squat_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-86.76,
					190.779,
					1005.028
				},
				rotationVInput = {
					21.709,
					40.867,
					-0.002
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91625055,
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
						portId = "In",
						nodeId = 39
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 7.1,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-86.817,
					190.395,
					1005.747
				},
				rotationVInput = {
					21.193,
					45.852,
					-0.002
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91628145,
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
		{
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5190015,
				positionVInput = {
					-86.026,
					189.199,
					1007.341
				},
				rotationVInput = {
					0,
					68.683,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -2054559206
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
			kind = 5,
			inputs = {
				staticIdVInput = -2054559206,
				playableStateVInput = "Squat_Start",
				playStartLoopEndVInput = true,
				loopDurationVInput = 99
			},
			fields = {
				entityType = 2,
				templateId = 5190015,
				processingTime = 1.7,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Squat_Start",
					"Squat_Loop",
					"Squat_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_Env_SceneObject_WaterStain_Loop.prefab",
				postionVInput = {
					-84.35,
					189.199,
					1006.874
				}
			},
			fields = {
				playOne = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 44
					}
				}
			}
		},
		{
			kind = 49,
			valueIn = {
				effectIdVInput = {
					portId = "EffectID",
					nodeId = 42
				},
				generatorIdVInput = {
					portId = "GeneratorID",
					nodeId = 42
				}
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
						portId = "In",
						nodeId = 45
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 43
					}
				}
			}
		},
		{
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_Env_SceneObject_WaterStain.prefab",
				postionVInput = {
					-84.35,
					189.199,
					1006.874
				}
			},
			fields = {
				playOne = true
			},
			flowIn = {
				In = 0
			}
		}
	}
}
