-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91362876.lua

return {
	startNodeId = 38,
	dialogueId = 91362876,
	schema = 1,
	nodes = {
		[31] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003290,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.12,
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
				npcStaticId = -1912790590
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
		[32] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003291,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 0,
				matchAudioDuration = true,
				duration = 10.5,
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
				npcStaticId = -509402028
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
		[33] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003292,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1912790590
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 34,
						portId = "In"
					}
				}
			}
		},
		[34] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003293,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1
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
				}
			}
		},
		[35] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003294,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.62,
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
				npcStaticId = -1912790590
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
				}
			}
		},
		[36] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003295,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.62,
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
				npcStaticId = -1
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
				}
			}
		},
		[38] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						nodeId = 39,
						portId = "In"
					}
				}
			}
		},
		[39] = {
			kind = 22,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 87,
						portId = "In"
					}
				}
			}
		},
		[40] = {
			kind = 58,
			inputs = {
				waitPlayerIdleVInput = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 41,
						portId = "In"
					}
				}
			}
		},
		[41] = {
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
						nodeId = 43,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 62,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 66,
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
						nodeId = 63,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 65,
						portId = "In"
					}
				}
			}
		},
		[43] = {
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
						nodeId = 61,
						portId = "In"
					}
				}
			}
		},
		[44] = {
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
						nodeId = 31,
						portId = "In"
					}
				}
			}
		},
		[53] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[54] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 55,
						portId = "In"
					}
				}
			}
		},
		[55] = {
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
						nodeId = 56,
						portId = "In"
					}
				}
			}
		},
		[56] = {
			kind = 10,
			inputs = {
				showAllUIVInput = false,
				resumeNearbyMonsterAIVInput = false,
				enablePlayerMoveVInput = false,
				showTopLogoVInput = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 57,
						portId = "In"
					}
				}
			}
		},
		[57] = {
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
						nodeId = 58,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 60,
						portId = "In"
					}
				}
			}
		},
		[58] = {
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
						nodeId = 59,
						portId = "In"
					}
				}
			}
		},
		[59] = {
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
						nodeId = 53,
						portId = "End"
					}
				}
			}
		},
		[60] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[61] = {
			kind = 89,
			fields = {
				cameraId = 91665050,
				runtime = {
					slotList = {
						{
							type = 4,
							position = {
								816.22,
								102.35,
								-60.99
							},
							rotation = {
								0,
								0.81,
								0,
								-0.58
							}
						},
						{
							type = 4,
							position = {
								816.36,
								102.35,
								-61.98
							},
							rotation = {
								0,
								0.69,
								0,
								-0.72
							}
						},
						{
							type = 4,
							position = {
								814.24,
								102.35,
								-61.27
							},
							rotation = {
								0,
								0.72,
								0,
								0.69
							}
						},
						{
							type = 4,
							position = {
								814.38,
								102.35,
								-62.26
							},
							rotation = {
								0,
								0.58,
								0,
								0.81
							}
						}
					}
				},
				slotList = {
					{
						VirtualActorId = -509402028,
						type = 4
					},
					{
						VirtualActorId = -1908606096,
						type = 4
					},
					{
						VirtualActorId = -1912790590,
						type = 4
					},
					{
						VirtualActorId = -770228986,
						type = 4
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 44,
						portId = "In"
					}
				}
			}
		},
		[62] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020016,
				virtualEntityTypeVInput = 2
			},
			fields = {
				entityId = -1912790590,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[63] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020034,
				virtualEntityTypeVInput = 2
			},
			fields = {
				entityId = -770228986,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[65] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020022,
				virtualEntityTypeVInput = 2
			},
			fields = {
				entityId = -1908606096,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[66] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1
			},
			fields = {
				entityId = -509402028,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[70] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				blendFuncVInput = "EaseOut",
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					819.367,
					104.199,
					-60.88
				},
				rotationVInput = {
					12.074,
					259.169,
					0
				}
			},
			fields = {
				cameraId = 91665054,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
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
						nodeId = 32,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 82,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 81,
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
						nodeId = 33,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 84,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 83,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 85,
						portId = "In"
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
						nodeId = 35,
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
		[75] = {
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
						nodeId = 36,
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
		[79] = {
			kind = 90,
			fields = {
				cameraId = 91665059,
				runtime = {
					slotList = {
						{
							type = 4,
							position = {
								816.22,
								102.35,
								-60.99
							},
							rotation = {
								0,
								0.81,
								0,
								-0.58
							}
						},
						{
							type = 4,
							position = {
								816.36,
								102.35,
								-61.98
							},
							rotation = {
								0,
								0.69,
								0,
								-0.72
							}
						},
						{
							type = 4,
							position = {
								814.24,
								102.35,
								-61.27
							},
							rotation = {
								0,
								0.72,
								0,
								0.69
							}
						},
						{
							type = 4,
							position = {
								814.38,
								102.35,
								-62.26
							},
							rotation = {
								0,
								0.58,
								0,
								0.81
							}
						}
					},
					dialogsetCameraData = {
						followMode = 4,
						id = 12,
						openDof = false,
						name = "Camera_人像_单人_A2",
						lookAtTargetType = 2,
						lookAtTargetID = 2,
						lookAtMode = 2,
						fov = 23,
						followTargetType = 2,
						followTargetID = 2,
						followPipelineData = {
							orbitalBias = 60,
							groupFramingSize = 0,
							cameraDistance = 0,
							screenY = 0,
							screenX = 0,
							followOffset = {
								0,
								0,
								-1
							},
							trackedObjectOffset = {
								0,
								0,
								0
							}
						},
						lookAtPipelineData = {
							orbitalBias = 0,
							groupFramingSize = 0.5,
							cameraDistance = 0,
							screenY = 0.5,
							screenX = 0.5,
							followOffset = {
								0,
								0,
								0
							},
							trackedObjectOffset = {
								0,
								0,
								-0.05
							}
						},
						position = {
							815.27,
							103.7,
							-60.58
						},
						rotation = {
							0,
							0.95,
							0,
							0.31
						},
						followTargetGroup = {
							updateMethod = 2,
							rotationMode = 0,
							positionMode = 0,
							id = 2,
							position = {
								816.37,
								103.7,
								-61.98
							},
							rotation = {
								0,
								-0.66,
								0,
								-0.76
							},
							targets = {
								{
									partIndex = 0,
									type = 4,
									subPartIndex = 0,
									id = 11,
									slotIndex = 1,
									entityId = -1908606096,
									partID = 0,
									bindingMode = 0,
									VirtualActorId = -1908606096,
									bindingBoneName = "head",
									weight = 0.8,
									radius = 0.2,
									virtualTargetId = 11,
									position = {
										816.37,
										103.7,
										-61.98
									},
									rotation = {
										-0.71,
										0.71,
										0.01,
										-0.01
									}
								},
								{
									partIndex = 0,
									type = 4,
									subPartIndex = 2,
									id = 18,
									slotIndex = 1,
									entityId = -1908606096,
									partID = 2,
									bindingMode = 0,
									VirtualActorId = -1908606096,
									bindingBoneName = "Bip001 Head",
									weight = 0.2,
									radius = 0,
									virtualTargetId = 18,
									position = {
										816.36,
										103.35,
										-61.98
									},
									rotation = {
										-0.67,
										0.74,
										0.01,
										-0.01
									}
								}
							}
						},
						lookAtTargetGroup = {
							updateMethod = 2,
							rotationMode = 0,
							positionMode = 0,
							id = 2,
							position = {
								816.37,
								103.7,
								-61.98
							},
							rotation = {
								0,
								-0.66,
								0,
								-0.76
							},
							targets = {
								{
									partIndex = 0,
									type = 4,
									subPartIndex = 0,
									id = 11,
									slotIndex = 1,
									entityId = -1908606096,
									partID = 0,
									bindingMode = 0,
									VirtualActorId = -1908606096,
									bindingBoneName = "head",
									weight = 0.8,
									radius = 0.2,
									virtualTargetId = 11,
									position = {
										816.37,
										103.7,
										-61.98
									},
									rotation = {
										-0.71,
										0.71,
										0.01,
										-0.01
									}
								},
								{
									partIndex = 0,
									type = 4,
									subPartIndex = 2,
									id = 18,
									slotIndex = 1,
									entityId = -1908606096,
									partID = 2,
									bindingMode = 0,
									VirtualActorId = -1908606096,
									bindingBoneName = "Bip001 Head",
									weight = 0.2,
									radius = 0,
									virtualTargetId = 18,
									position = {
										816.36,
										103.35,
										-61.98
									},
									rotation = {
										-0.67,
										0.74,
										0.01,
										-0.01
									}
								}
							}
						},
						blendData = {
							blendFunc = 2,
							blendOutTime = -1,
							blendInTime = -1
						},
						movementData = {
							type = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[81] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Shrug",
				staticIdVInput = -509402028
			},
			fields = {
				processingTime = 3.733,
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				templateId = 152001
			},
			flowIn = {
				In = 0
			}
		},
		[82] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				blendFuncVInput = "EaseOut",
				positionVInput = {
					814.586,
					103.58,
					-60.275
				},
				rotationVInput = {
					0,
					115.9,
					0
				}
			},
			fields = {
				cameraId = 91665061,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[83] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1912790590,
				playStartLoopEndVInput = true,
				playableStateVInput = "Emotion_Anger01_Start"
			},
			fields = {
				processingTime = 1.667,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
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
		[84] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				blendFuncVInput = "EaseOut",
				positionVInput = {
					815.652,
					103.693,
					-60.078
				},
				rotationVInput = {
					0,
					227.882,
					0
				}
			},
			fields = {
				cameraId = 91665065,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[85] = {
			kind = 19,
			inputs = {
				staticIdVInput = -770228986,
				moveTypeVInput = 2,
				targetEulerAngleVInput = {
					0,
					290.392,
					0
				},
				targetPositionVInput = {
					806.93,
					104.68,
					-68.94
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							outTangent = 1,
							inWeight = 0,
							weightedMode = 0,
							outWeight = 0,
							value = 0,
							time = 0,
							inTangent = 0
						},
						{
							outTangent = 0,
							inWeight = 0,
							weightedMode = 0,
							outWeight = 0,
							value = 1,
							time = 1,
							inTangent = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[86] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1912790590,
				durationVInput = 0.5,
				targetEulerAngleVInput = {
					0,
					192.59,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		[87] = {
			kind = 24,
			inputs = {
				switchToPetVInput = true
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
		[88] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[89] = {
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
					hideMarkShare = false,
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					toplogoComList = {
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
						quest = true,
						photo = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 88,
						portId = "End"
					}
				},
				Out = {
					{
						nodeId = 40,
						portId = "In"
					}
				}
			}
		}
	}
}
