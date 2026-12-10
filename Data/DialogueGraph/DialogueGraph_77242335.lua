-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_77242335.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 77242335,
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
				switchToWalkVInput = true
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
			kind = 39,
			inputs = {
				fovBlendFuncVInput = "Linear",
				blendToFovVInput = 60,
				targetZoomVInput = 0.15,
				maxLockTimeVInput = 5,
				fovBlendTimeVInput = 2,
				playerCamShoulderVInput = {
					0.25,
					-0.1,
					0.2
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 4,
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
						nodeId = 5,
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
						nodeId = 6,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 17,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 39,
			inputs = {
				fovBlendFuncVInput = "Linear",
				blendToFovVInput = 40,
				maxLockTimeVInput = 1,
				fovBlendTimeVInput = 2,
				playerCamShoulderVInput = {
					0.25,
					-0.1,
					0.2
				}
			},
			valueIn = {
				faceToTargetVInput = {
					nodeId = 21,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 7,
						portId = "In"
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
						nodeId = 8,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 47,
			inputs = {
				fovBlendOutFuncVInput = "Linear"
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
						nodeId = 10,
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
						nodeId = 11,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 15,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 39,
			inputs = {
				fovBlendFuncVInput = "Linear",
				blendToFovVInput = 40,
				maxLockTimeVInput = 1,
				fovBlendTimeVInput = 1,
				playerCamShoulderVInput = {
					0.25,
					-0.1,
					0.2
				}
			},
			valueIn = {
				faceToTargetVInput = {
					nodeId = 22,
					portId = "BoneTransform"
				}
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
						nodeId = 13,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 47,
			inputs = {
				fovBlendOutFuncVInput = "Linear",
				fovBlendOutTimeVInput = 2,
				cancelFocusToTargetVInput = true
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
		{
			kind = 39,
			inputs = {
				fovBlendFuncVInput = "Linear",
				blendToFovVInput = 60,
				targetZoomVInput = 0.15,
				maxLockTimeVInput = 999,
				fovBlendTimeVInput = 2,
				playerCamShoulderVInput = {
					0.25,
					-0.1,
					0.2
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				LockTimeOut = {
					{
						nodeId = 0,
						portId = "End"
					}
				}
			}
		},
		{
			kind = 4,
			fields = {
				delayTime = 0.3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 16,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3707800,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 24,
					portId = "EntityID"
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				duration = 2,
				animInName = "UI_Ani_Dialogue_Show",
				disableCamera = false,
				npcId = 400132,
				portCount = 1,
				anim = "Emotion_Anger_Start",
				activePanelAnim = false,
				npcStaticId = 76707200,
				skipTime = 0,
				chatType = 9,
				animCfg = {
					"Emotion_Anger_Start",
					"Emotion_Anger_Loop",
					"Emotion_Anger_End",
					{
						[1] = true,
						[2] = 0
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 4,
			fields = {
				delayTime = 0.3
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 3707850,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				disableCamera = false,
				duration = 3,
				animInName = "UI_Ani_Dialogue_Show",
				animLoopEInvoke = -1,
				npcId = 0,
				npcStaticId = 76878190,
				portCount = 1,
				skipTime = 0,
				activePanelAnim = false,
				chatType = 9
			},
			flowIn = {
				In = 0
			}
		},
		[21] = {
			kind = 17,
			inputs = {
				staticIdVInput = 79670743
			},
			fields = {
				entityType = 2
			}
		},
		[22] = {
			kind = 17,
			inputs = {
				staticIdVInput = 79670741
			},
			fields = {
				entityType = 2
			}
		},
		[24] = {
			kind = 9,
			inputs = {
				staticIdVInput = 76707200
			},
			fields = {
				entityType = 2
			}
		}
	}
}
