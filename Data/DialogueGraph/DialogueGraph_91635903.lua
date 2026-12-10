-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91635903.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91635903,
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
						nodeId = 76
					}
				}
			}
		},
		[5] = {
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
						nodeId = 81
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 78
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 100
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 101
					}
				}
			}
		},
		[6] = {
			kind = 27,
			fields = {
				uid = 306,
				param = {
					style = 1,
					title = "CHARACTER_APPEARANCE_DESC_ft02",
					name = "CHARACTER_APPEARANCE_NAME_ft02",
					pos = {
						1500,
						-750,
						0
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				CloseOut = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		[71] = {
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
						nodeId = 94
					}
				}
			}
		},
		[74] = {
			kind = 10,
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
		[75] = {
			kind = 3,
			inputs = {
				fovVInput = 38,
				blendFuncVInput = "Cubic",
				blendExponentVInput = 0,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					837.31,
					162.37,
					-43.98
				},
				rotationVInput = {
					345.4,
					357.6,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 148,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 243,
				fStop = 4.29,
				cameraId = 91640106
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 90
					}
				}
			}
		},
		[76] = {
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
						portId = "In",
						nodeId = 74
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 79
					}
				}
			}
		},
		[78] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "Cubic",
				blendExponentVInput = 0,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					820.994,
					165.151,
					-61.315
				},
				rotationVInput = {
					3.7,
					34.508,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 110,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4.17,
				cameraId = 91679819
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 83
					}
				}
			}
		},
		[79] = {
			kind = 22,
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
		[80] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.6
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 82
					}
				}
			}
		},
		[81] = {
			kind = 4,
			fields = {
				delayTime = 0.6
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 80
					}
				}
			}
		},
		[82] = {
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
						nodeId = 89
					}
				}
			}
		},
		[83] = {
			kind = 3,
			inputs = {
				fovVInput = 54,
				blendTimeVInput = 18,
				blendFuncVInput = "EaseOut",
				blendExponentVInput = 0,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					824,
					167,
					-51.4
				},
				rotationVInput = {
					5.7,
					36,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 79,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4.3,
				cameraId = 91679822
			},
			flowIn = {
				In = 0
			}
		},
		[89] = {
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
						nodeId = 6
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 98
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 91
					}
				}
			}
		},
		[90] = {
			kind = 3,
			inputs = {
				fovVInput = 38,
				blendTimeVInput = 22,
				blendFuncVInput = "Linear",
				blendExponentVInput = 0,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					837.682,
					163.149,
					-46.788
				},
				rotationVInput = {
					355.692,
					354.1,
					0.003
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 114,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 243,
				fStop = 4,
				cameraId = 91679847
			},
			flowIn = {
				In = 0
			}
		},
		[91] = {
			kind = 4,
			fields = {
				delayTime = 6
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 75
					}
				}
			}
		},
		[92] = {
			kind = 22,
			inputs = {
				blendVInput = 0.4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 93
					}
				}
			}
		},
		[93] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.6
			},
			flowIn = {
				In = 0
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
		[94] = {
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
						nodeId = 92
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 99
					}
				}
			}
		},
		[95] = {
			kind = 21,
			inputs = {
				blendTimeVInput = 1.6
			},
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[97] = {
			kind = 3,
			inputs = {
				fovVInput = 52,
				blendTimeVInput = 20,
				blendExponentVInput = 0,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					827.52,
					162.05,
					-50.564
				},
				rotationVInput = {
					351.3,
					46.9,
					0.003
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 204,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 230,
				fStop = 4,
				cameraId = 91679859
			},
			flowIn = {
				In = 0
			}
		},
		[98] = {
			kind = 3,
			inputs = {
				fovVInput = 54,
				blendFuncVInput = "Cubic",
				blendExponentVInput = 0,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					829.599,
					164.047,
					-41.25
				},
				rotationVInput = {
					354.145,
					71.467,
					0.003
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 182,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 3.08,
				cameraId = 91679877
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 97
					}
				}
			}
		},
		[99] = {
			kind = 3,
			inputs = {
				fovVInput = 52,
				blendFuncVInput = "Cubic",
				blendExponentVInput = 0,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					820.3,
					164,
					-54.43
				},
				rotationVInput = {
					0.3,
					36,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 79,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4.3,
				cameraId = 91679879
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 95
					}
				}
			}
		},
		[100] = {
			kind = 24,
			inputs = {
				switchToPlayerVInput = true
			},
			flowIn = {
				In = 0
			}
		},
		[101] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					35.6,
					0
				},
				targetPositionVInput = {
					815.4,
					161.97,
					-67.47
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			}
		}
	}
}
