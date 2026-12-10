-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91369458.lua

return {
	startNodeId = 1,
	dialogueId = 91369458,
	schema = 1,
	nodes = {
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
						nodeId = 137,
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
				portCount = 6
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["1"] = {
					{
						nodeId = 29,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 30,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 31,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 133,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 63,
						portId = "In"
					}
				}
			}
		},
		[29] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020016,
				positionVInput = {
					923.369,
					97.548,
					-178.804
				},
				rotationVInput = {
					0,
					249.308,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1912790590
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 64,
						portId = "In"
					}
				}
			}
		},
		[30] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020034,
				positionVInput = {
					923.549,
					97.7,
					-179.787
				},
				rotationVInput = {
					0,
					269.879,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -770228986
			},
			flowIn = {
				In = 0
			}
		},
		[31] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020022,
				positionVInput = {
					921.402,
					97.605,
					-179.165
				},
				rotationVInput = {
					0,
					89.879,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1908606096
			},
			flowIn = {
				In = 0
			}
		},
		[33] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003140,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.25,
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
						nodeId = 56,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 57,
						portId = "In"
					}
				}
			}
		},
		[36] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003143,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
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
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 38,
						portId = "In"
					}
				}
			}
		},
		[37] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003144,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.88,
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
						nodeId = 38,
						portId = "In"
					}
				}
			}
		},
		[38] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003145,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 7.5,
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
						nodeId = 71,
						portId = "In"
					}
				}
			}
		},
		[39] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003146,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 7.62,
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
						nodeId = 58,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 59,
						portId = "In"
					}
				}
			}
		},
		[42] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003149,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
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
						nodeId = 73,
						portId = "In"
					}
				}
			}
		},
		[43] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003150,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.12,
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
						nodeId = 73,
						portId = "In"
					}
				}
			}
		},
		[44] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003151,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.12,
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
						nodeId = 110,
						portId = "In"
					}
				}
			}
		},
		[45] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003170,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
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
						nodeId = 107,
						portId = "In"
					}
				}
			}
		},
		[46] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003180,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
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
						nodeId = 77,
						portId = "In"
					}
				}
			}
		},
		[47] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003181,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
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
				skipTime = 0,
				npcStaticId = -1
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
		[48] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003182,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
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
				npcStaticId = -1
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
		[49] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003183,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 0,
				matchAudioDuration = true,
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
				npcStaticId = -1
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
				}
			}
		},
		[50] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003184,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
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
				npcStaticId = -1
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
				}
			}
		},
		[51] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003185,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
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
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 117,
						portId = "In"
					}
				}
			}
		},
		[52] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003186,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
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
						nodeId = 123,
						portId = "In"
					}
				}
			}
		},
		[53] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003187,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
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
				npcStaticId = -1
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
				}
			}
		},
		[54] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003188,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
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
						nodeId = 80,
						portId = "In"
					}
				}
			}
		},
		[55] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003189,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.75,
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
						nodeId = 60,
						portId = "In"
					}
				}
			}
		},
		[56] = {
			kind = 7,
			fields = {
				dialogueId = 9003141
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
		[57] = {
			kind = 7,
			fields = {
				dialogueId = 9003142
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
		[58] = {
			kind = 7,
			fields = {
				dialogueId = 9003147
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 89,
						portId = "In"
					}
				}
			}
		},
		[59] = {
			kind = 7,
			fields = {
				dialogueId = 9003148
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 99,
						portId = "In"
					}
				}
			}
		},
		[60] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 81,
						portId = "In"
					}
				}
			}
		},
		[61] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[63] = {
			kind = 1,
			inputs = {
				enableFadeOutVInput = true,
				dialogueIdVInput = 3901900,
				disablePresetLookAtVInput = true,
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
				blackScreenPlayType = 1,
				blackScreenIntervalTime = 1.5,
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
						nodeId = 33,
						portId = "In"
					}
				}
			}
		},
		[64] = {
			kind = 89,
			fields = {
				cameraId = 91664844,
				runtime = {
					slotList = {
						{
							type = 3,
							position = {
								931.85,
								103.52,
								-159.33
							},
							rotation = {
								0.03,
								0.04,
								-0.01,
								-1
							}
						},
						{
							type = 4,
							position = {
								930.85,
								103.51,
								-159.23
							},
							rotation = {
								0.03,
								-0.14,
								0,
								-0.99
							}
						},
						{
							type = 4,
							position = {
								932.03,
								103.66,
								-157.34
							},
							rotation = {
								0,
								0.99,
								-0.03,
								-0.14
							}
						},
						{
							type = 4,
							position = {
								931.04,
								103.65,
								-157.25
							},
							rotation = {
								-0.01,
								1,
								-0.03,
								0.04
							}
						}
					}
				},
				slotList = {
					{
						type = 3,
						entityId = 2
					},
					{
						type = 4,
						VirtualActorId = -1908606096
					},
					{
						type = 4,
						VirtualActorId = -1912790590
					},
					{
						type = 4,
						VirtualActorId = -770228986
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 96,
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
						nodeId = 36,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 97,
						portId = "In"
					}
				}
			}
		},
		[70] = {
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
						nodeId = 37,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 97,
						portId = "In"
					}
				}
			}
		},
		[71] = {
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
						nodeId = 39,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 98,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 141,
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
						nodeId = 44,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 101,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 103,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 128,
						portId = "In"
					}
				}
			}
		},
		[77] = {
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
						nodeId = 139,
						portId = "In"
					}
				}
			}
		},
		[79] = {
			kind = 3,
			inputs = {
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					918.473,
					100.898,
					-151.851
				},
				rotationVInput = {
					6.488,
					312.72,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664886,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[80] = {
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
						nodeId = 55,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 79,
						portId = "In"
					}
				}
			}
		},
		[81] = {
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
						nodeId = 82,
						portId = "In"
					}
				}
			}
		},
		[82] = {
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
						nodeId = 83,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 86,
						portId = "In"
					}
				}
			}
		},
		[83] = {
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
						nodeId = 84,
						portId = "In"
					}
				}
			}
		},
		[84] = {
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
						nodeId = 61,
						portId = "End"
					}
				}
			}
		},
		[86] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[89] = {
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
						nodeId = 42,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 135,
						portId = "In"
					}
				}
			}
		},
		[90] = {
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
						nodeId = 48,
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
						nodeId = 50,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 115,
						portId = "In"
					}
				}
			}
		},
		[94] = {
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
						nodeId = 49,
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
						nodeId = 130,
						portId = "In"
					}
				}
			}
		},
		[96] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 10,
				blendFuncVInput = "EaseOut",
				fovVInput = 30,
				cameraMovementTypeVInput = 1,
				cameraMovementVectorVInput = {
					0,
					0,
					0.5
				},
				positionVInput = {
					935.767,
					106.424,
					-154.547
				},
				rotationVInput = {
					19.803,
					229.333,
					2.701
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664904,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[97] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 10,
				blendFuncVInput = "EaseOut",
				fovVInput = 30,
				cameraMovementTypeVInput = 1,
				cameraMovementVectorVInput = {
					0,
					0,
					0.3
				},
				positionVInput = {
					932.561,
					104.874,
					-158.568
				},
				rotationVInput = {
					0.28,
					334.558,
					2.39
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664914,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[98] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 20,
				blendFuncVInput = "EaseOut",
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementVectorVInput = {
					0,
					-0.2,
					0
				},
				positionVInput = {
					933.747,
					105.044,
					-156.907
				},
				rotationVInput = {
					5.972,
					223.273,
					2.258
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664918,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[99] = {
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
						nodeId = 43,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 135,
						portId = "In"
					}
				}
			}
		},
		[101] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendFuncVInput = "EaseOut",
				positionVInput = {
					932.974,
					104.742,
					-159.423
				},
				rotationVInput = {
					0.28,
					334.558,
					2.39
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664920,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[102] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendFuncVInput = "EaseOut",
				positionVInput = {
					930.158,
					105.256,
					-158.025
				},
				rotationVInput = {
					13.415,
					301.496,
					2.308
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664921,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 138,
						portId = "In"
					}
				}
			}
		},
		[103] = {
			kind = 19,
			inputs = {
				staticIdVInput = -770228986,
				speedVInput = 0.9,
				moveTypeVInput = 2,
				autoPathfindingVInput = true,
				targetEulerAngleVInput = {
					0,
					-33.565,
					0
				},
				targetPositionVInput = {
					926.365,
					103.41,
					-156.448
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							outTangent = 1,
							inTangent = 0,
							value = 0,
							weightedMode = 0,
							time = 0,
							outWeight = 0,
							inWeight = 0
						},
						{
							outTangent = 0,
							inTangent = 1,
							value = 1,
							weightedMode = 0,
							time = 1,
							outWeight = 0,
							inWeight = 0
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
						nodeId = 111,
						portId = "1"
					}
				}
			}
		},
		[106] = {
			kind = 26,
			inputs = {
				staticIdVInput = -770228986,
				durationVInput = 0.7,
				targetEulerAngleVInput = {
					0,
					-247.63,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 109,
						portId = "In"
					}
				}
			}
		},
		[107] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 111,
						portId = "0"
					}
				}
			}
		},
		[109] = {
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
						nodeId = 46,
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
						nodeId = 126,
						portId = "In"
					}
				}
			}
		},
		[110] = {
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
						nodeId = 45,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 102,
						portId = "In"
					}
				}
			}
		},
		[111] = {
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
						nodeId = 106,
						portId = "In"
					}
				}
			}
		},
		[113] = {
			kind = 5,
			inputs = {
				staticIdVInput = -770228986,
				playableStateVInput = "Behav_Angry"
			},
			fields = {
				templateId = 5020034,
				processingTime = 5.083,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[115] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 12,
				blendFuncVInput = "EaseOut",
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementVectorVInput = {
					0,
					0,
					-0.3
				},
				positionVInput = {
					932.524,
					104.834,
					-158.503
				},
				rotationVInput = {
					356.845,
					331.32,
					2.394
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664939,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[116] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendFuncVInput = "EaseOut",
				positionVInput = {
					928.25,
					104.276,
					-156.915
				},
				rotationVInput = {
					12.155,
					293.423,
					2.297
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664940,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[117] = {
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
						nodeId = 52,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 116,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 136,
						portId = "In"
					}
				}
			}
		},
		[120] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 12,
				blendFuncVInput = "EaseOut",
				fovVInput = 33,
				cameraMovementTypeVInput = 1,
				cameraMovementVectorVInput = {
					0,
					0,
					0.3
				},
				positionVInput = {
					931.717,
					105.074,
					-155.608
				},
				rotationVInput = {
					8.324,
					179.185,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664945,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[121] = {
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
						nodeId = 131,
						portId = "In"
					}
				}
			}
		},
		[123] = {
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
				},
				["1"] = {
					{
						nodeId = 140,
						portId = "In"
					}
				}
			}
		},
		[126] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2,
				durationVInput = 0.7,
				targetEulerAngleVInput = {
					356.149,
					338.8,
					0.921
				}
			},
			flowIn = {
				In = 0
			}
		},
		[127] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1912790590,
				durationVInput = 0.8,
				targetEulerAngleVInput = {
					3.929,
					314.8,
					0.493
				}
			},
			flowIn = {
				In = 0
			}
		},
		[128] = {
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
						nodeId = 127,
						portId = "In"
					}
				}
			}
		},
		[130] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1912790590,
				durationVInput = 0.5,
				targetEulerAngleVInput = {
					3.929,
					-180.08,
					0.493
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 143,
						portId = "In"
					}
				}
			}
		},
		[131] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				blendFuncVInput = "EaseOut",
				positionVInput = {
					932.524,
					104.834,
					-158.503
				},
				rotationVInput = {
					356.845,
					331.32,
					2.394
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664964,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[132] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				blendFuncVInput = "EaseOut",
				positionVInput = {
					932.279,
					105.003,
					-158.243
				},
				rotationVInput = {
					5.459,
					200.401,
					2.04
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664967,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[133] = {
			kind = 5,
			inputs = {
				speedVInput = 1.2,
				playableStateVInput = "Emotion_Laugh_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = -1912790590
			},
			fields = {
				templateId = 5020016,
				processingTime = 1,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Emotion_Laugh_Start",
					"Emotion_Laugh_Loop",
					"Emotion_Laugh_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[135] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1908606096,
				playableStateVInput = "Behav_Happy"
			},
			fields = {
				templateId = 5020022,
				processingTime = 6.05,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[136] = {
			kind = 5,
			inputs = {
				staticIdVInput = -770228986,
				playableStateVInput = "Behav_Happy"
			},
			fields = {
				templateId = 5020034,
				processingTime = 5.25,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[137] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[138] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendFuncVInput = "EaseOut",
				blendTimeVInput = 3,
				positionVInput = {
					929.382,
					104.754,
					-157.537
				},
				rotationVInput = {
					13.415,
					301.496,
					2.308
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664984,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[139] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				blendFuncVInput = "EaseOut",
				positionVInput = {
					932.511,
					104.43,
					-158.444
				},
				rotationVInput = {
					359.904,
					246.585,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664992,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[140] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				blendFuncVInput = "EaseOut",
				positionVInput = {
					932.511,
					104.43,
					-158.444
				},
				rotationVInput = {
					359.904,
					246.585,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				cameraId = 91664993,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[141] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Story_Akimbo02_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 152001,
				processingTime = 0.9,
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				aniStateList = {
					"",
					"",
					""
				}
			},
			flowIn = {
				In = 0
			}
		},
		[143] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1912790590,
				playableStateVInput = "Emotion_Smile_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020016,
				processingTime = 1.733,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"",
					"",
					""
				}
			},
			flowIn = {
				In = 0
			}
		}
	}
}
