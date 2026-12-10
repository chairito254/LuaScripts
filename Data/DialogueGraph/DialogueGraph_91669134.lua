-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91669134.lua

return {
	startNodeId = 1,
	dialogueId = 91669134,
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
					toplogoComList = {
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
						actionState = true,
						vlog = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 18,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 3,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 13,
			inputs = {
				staticIdVInput = 91668502
			},
			fields = {
				resetOrientation = false,
				reactPreset = 0,
				nodeMode = 0,
				enableGroupLookAt = true,
				enableDefaultLookAt = true,
				cameraPreset = 1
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
						nodeId = 5,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 22,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 91927053,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcId = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false,
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				anim = "StunLoop",
				activePanelAnim = false,
				duration = 2,
				npcStaticId = 0,
				chatType = 3,
				skipTime = 0,
				animCfg = {
					[1] = "StunLoop",
					[2] = {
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
						nodeId = 8,
						portId = "In"
					}
				}
			}
		},
		[8] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91927054,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcId = 201873,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false,
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				anim = "Behav_Happy",
				activePanelAnim = false,
				duration = 2,
				npcStaticId = -1,
				chatType = 3,
				skipTime = 0,
				animCfg = {
					[1] = "Behav_Happy",
					[2] = {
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
						nodeId = 9,
						portId = "In"
					}
				}
			}
		},
		[9] = {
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
						nodeId = 10,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 20,
						portId = "In"
					}
				}
			}
		},
		[10] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91927055,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 2,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcId = 201873,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false,
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				anim = "Behav_Happy",
				activePanelAnim = false,
				duration = 2,
				npcStaticId = -1,
				chatType = 3,
				skipTime = 0,
				animCfg = {
					[1] = "Behav_Happy",
					[2] = {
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
						nodeId = 23,
						portId = "In"
					}
				}
			}
		},
		[11] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91927056,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 2,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcId = 201873,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false,
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				anim = "Behav_Happy",
				activePanelAnim = false,
				duration = 2,
				npcStaticId = -1,
				chatType = 3,
				skipTime = 0,
				animCfg = {
					[1] = "Behav_Happy",
					[2] = {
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
						nodeId = 29,
						portId = "In"
					}
				}
			}
		},
		[16] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91927057,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcId = 201873,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false,
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				anim = "StunLoop",
				activePanelAnim = false,
				duration = 2,
				npcStaticId = -1,
				chatType = 3,
				skipTime = 0,
				animCfg = {
					[1] = "StunLoop",
					[2] = {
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
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		[17] = {
			kind = 12,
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
		[18] = {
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
		[20] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91668502
			},
			fields = {
				emojiName = "Love",
				duration = 2
			},
			flowIn = {
				In = 0
			}
		},
		[21] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91668502
			},
			fields = {
				emojiName = "Angry",
				duration = 2
			},
			flowIn = {
				In = 0
			}
		},
		[22] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91668502
			},
			fields = {
				emojiName = "Cold",
				duration = 2
			},
			flowIn = {
				In = 0
			}
		},
		[23] = {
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
						nodeId = 11,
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
		[24] = {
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
						nodeId = 25,
						portId = "In"
					}
				}
			}
		},
		[25] = {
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
		[26] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5070104
			},
			valueIn = {
				positionVInput = {
					nodeId = 30,
					portId = "Position"
				},
				rotationVInput = {
					nodeId = 30,
					portId = "EulerAngles"
				}
			},
			fields = {
				entityId = -1126607919,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 27,
						portId = "In"
					}
				}
			}
		},
		[27] = {
			kind = 19,
			inputs = {
				moveTypeVInput = 0,
				durationVInput = 5,
				faceMoveDirectionVInput = false,
				moveModeVInput = 1
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 26,
					portId = "EntityID"
				},
				targetEulerAngleVInput = {
					nodeId = 31,
					portId = "EulerAngles"
				},
				targetPositionVInput = {
					nodeId = 31,
					portId = "Position"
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
							inWeight = 0,
							weightedMode = 0,
							outWeight = 0,
							time = 0,
							outTangent = 1,
							value = 0
						},
						{
							inTangent = 1,
							inWeight = 0,
							weightedMode = 0,
							outWeight = 0,
							time = 1,
							outTangent = 0,
							value = 1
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
						nodeId = 28,
						portId = "In"
					}
				}
			}
		},
		[28] = {
			kind = 20,
			valueIn = {
				entityIdVInput = {
					nodeId = 26,
					portId = "EntityID"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[29] = {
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
						nodeId = 16,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 24,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 26,
						portId = "In"
					}
				}
			}
		},
		[30] = {
			kind = 17,
			inputs = {
				staticIdVInput = 91668502
			},
			fields = {
				entityType = 2
			}
		},
		[31] = {
			kind = 17,
			inputs = {
				boneNameVInput = "Bip001"
			},
			fields = {
				entityType = 0
			}
		},
		[32] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91927058,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcId = 201873,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = false,
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = true,
				anim = "StunLoop",
				activePanelAnim = false,
				duration = 2,
				npcStaticId = -1,
				chatType = 3,
				skipTime = 0,
				animCfg = {
					[1] = "StunLoop",
					[2] = {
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
						nodeId = 17,
						portId = "In"
					}
				}
			}
		}
	}
}
