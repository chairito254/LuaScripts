-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91672974.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91672974,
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
					modeType = 2,
					enhanceAmbientIntensity = true,
					blockCameraZoom = true,
					hideTopLogo = true,
					hideMarkShare = true,
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					disableSpaceFollow = true,
					applyStateConflict = true,
					pauseNearbyMonsterAI = true,
					exitCatchMode = true,
					resetAllActions = true,
					blockEvent = true,
					toplogoComList = {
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
						nodeId = 15,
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
				staticIdVInput = 91672962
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
						nodeId = 23,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 91927068,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				anim = "StunLoop",
				activePanelAnim = false,
				npcId = 0,
				matchAudioDuration = true,
				duration = 2.5,
				disableCamera = false,
				chatType = 2,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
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
						nodeId = 11,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 91927069,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				anim = "Behav_Happy",
				activePanelAnim = false,
				npcId = 201873,
				matchAudioDuration = true,
				duration = 2.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				npcStaticId = -1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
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
						nodeId = 26,
						portId = "In"
					}
				}
			}
		},
		[11] = {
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
						nodeId = 6,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 16,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 18,
						portId = "In"
					}
				}
			}
		},
		[14] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 15,
						portId = "In"
					}
				}
			}
		},
		[15] = {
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
		[16] = {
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
						nodeId = 17,
						portId = "In"
					}
				}
			}
		},
		[17] = {
			kind = 91,
			inputs = {
				presetNameVInput = "PM_Eff_Env_LVWater_Heartfire_Glow",
				playTypeVInput = 1,
				entityIdVInput = "2",
				durationVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[18] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5070104,
				virtualEntityTypeVInput = 2
			},
			valueIn = {
				positionVInput = {
					nodeId = 24,
					portId = "Position"
				},
				rotationVInput = {
					nodeId = 24,
					portId = "EulerAngles"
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
						nodeId = 19,
						portId = "In"
					}
				}
			}
		},
		[19] = {
			kind = 19,
			inputs = {
				moveModeVInput = 1,
				faceMoveDirectionVInput = false,
				moveTypeVInput = 0,
				durationVInput = 5
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 18,
					portId = "EntityID"
				},
				targetEulerAngleVInput = {
					nodeId = 25,
					portId = "EulerAngles"
				},
				targetPositionVInput = {
					nodeId = 25,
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
							inWeight = 0,
							time = 0,
							inTangent = 0,
							outTangent = 1,
							outWeight = 0,
							weightedMode = 0,
							value = 0
						},
						{
							inWeight = 0,
							time = 1,
							inTangent = 1,
							outTangent = 0,
							outWeight = 0,
							weightedMode = 0,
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
						nodeId = 20,
						portId = "In"
					}
				}
			}
		},
		[20] = {
			kind = 20,
			valueIn = {
				entityIdVInput = {
					nodeId = 18,
					portId = "EntityID"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[23] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91672962
			},
			fields = {
				duration = 2,
				emojiName = "Alert"
			},
			flowIn = {
				In = 0
			}
		},
		[24] = {
			kind = 17,
			inputs = {
				boneNameVInput = "Bip001 Head",
				staticIdVInput = 91672962
			},
			fields = {
				entityType = 2
			}
		},
		[25] = {
			kind = 17,
			inputs = {
				boneNameVInput = "Bip001"
			},
			fields = {
				entityType = 0
			}
		},
		[26] = {
			kind = 22,
			inputs = {
				blendVInput = 3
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
		}
	}
}
