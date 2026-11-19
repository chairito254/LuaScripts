-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91558176.lua

return {
	startNodeId = 3,
	dialogueId = 91558176,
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
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[3] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						nodeId = 4,
						portId = "In"
					}
				}
			}
		},
		[4] = {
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
						nodeId = 5,
						portId = "In"
					}
				}
			}
		},
		[5] = {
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
						nodeId = 6,
						portId = "In"
					}
				}
			}
		},
		[6] = {
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					disableSpaceFollow = true,
					applyStateConflict = true,
					pauseNearbyMonsterAI = true,
					toplogoComList = {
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
						photo = true,
						petFertility = true,
						petExchange = true,
						petChat = true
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
						nodeId = 7,
						portId = "In"
					}
				}
			}
		},
		[7] = {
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
						nodeId = 98,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 8,
						portId = "In"
					}
				}
			}
		},
		[8] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000100
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 9,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 81,
						portId = "In"
					}
				}
			}
		},
		[9] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000101
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 10,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 64,
						portId = "In"
					}
				}
			}
		},
		[10] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000102
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 11,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 47,
						portId = "In"
					}
				}
			}
		},
		[11] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000103
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 12,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 30,
						portId = "In"
					}
				}
			}
		},
		[12] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3003104
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				True = {
					{
						nodeId = 13,
						portId = "In"
					}
				}
			}
		},
		[13] = {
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
						nodeId = 26,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 14,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 28,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 24,
						portId = "In"
					}
				}
			}
		},
		[14] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-1063.624,
					102.223,
					558.76
				},
				rotationVInput = {
					0,
					232.956,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -989505828
			},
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					-1063.688,
					102.223,
					559.365
				},
				rotationVInput = {
					0,
					218.248,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -415407774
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
		[16] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-1063.432,
					102.223,
					557.6
				},
				rotationVInput = {
					0,
					305.571,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -669799096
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990011,
				positionVInput = {
					-1063.13,
					102.223,
					556.625
				},
				rotationVInput = {
					0,
					321.773,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -24899292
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
		[18] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990102,
				positionVInput = {
					-1066.12,
					102.22,
					561.59
				},
				rotationVInput = {
					0,
					111.38,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -111688092
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 19,
						portId = "In"
					}
				}
			}
		},
		[19] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990103,
				positionVInput = {
					-1067.47,
					102.22,
					559.19
				},
				rotationVInput = {
					0,
					75.39,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1714935642
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 20,
						portId = "In"
					}
				}
			}
		},
		[20] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990104,
				positionVInput = {
					-1064.92,
					102.22,
					555.5
				},
				rotationVInput = {
					0,
					33.31,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -96875651
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 21,
						portId = "In"
					}
				}
			}
		},
		[21] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990105,
				positionVInput = {
					-1065.96,
					102.22,
					555.8
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -263912010
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 22,
						portId = "In"
					}
				}
			}
		},
		[22] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990106,
				positionVInput = {
					-1064.57,
					102.22,
					558.18
				},
				rotationVInput = {
					0,
					70.87,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1191317739
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 23,
						portId = "In"
					}
				}
			}
		},
		[23] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990107,
				positionVInput = {
					-1065.28,
					102.22,
					559.96
				},
				rotationVInput = {
					0,
					81.1,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1919214310
			},
			flowIn = {
				In = 0
			}
		},
		[24] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990094,
				positionVInput = {
					-1066.453,
					102.92,
					558.042
				},
				rotationVInput = {
					0,
					90.554,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1187243899
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 25,
						portId = "In"
					}
				}
			}
		},
		[25] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = -1187243899,
				defaultTransStateVInput = "Behav_HappyLoop",
				playableStateVInput = "Behav_HappyStart"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 990094,
				processingTime = 0,
				aniStateList = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[26] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1057.899,
					104.939,
					559.793
				},
				rotationVInput = {
					11.5,
					258.396,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 757,
				fStop = 5.44,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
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
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1056.95,
					110.103,
					565.535
				},
				rotationVInput = {
					31.267,
					232.097,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[28] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-1063.98,
					102.22,
					558.058
				},
				rotationVInput = {
					0,
					268.365,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1541445059
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 29,
						portId = "In"
					}
				}
			}
		},
		[29] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-1061.555,
					102.019,
					558.355
				},
				rotationVInput = {
					0,
					283.616,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1143763411
			},
			flowIn = {
				In = 0
			}
		},
		[30] = {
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
						nodeId = 43,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 31,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 45,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 41,
						portId = "In"
					}
				}
			}
		},
		[31] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-391.6,
					165.253,
					1223.922
				},
				rotationVInput = {
					0,
					44.996,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -989505828
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		[32] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					-391.453,
					165.253,
					1223.332
				},
				rotationVInput = {
					0,
					30.288,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -415407774
			},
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
		[33] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-391.951,
					165.253,
					1225.044
				},
				rotationVInput = {
					0,
					117.611,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -669799096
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
		[34] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990011,
				positionVInput = {
					-392.385,
					165.253,
					1225.968
				},
				rotationVInput = {
					0,
					133.813,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -24899292
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 35,
						portId = "In"
					}
				}
			}
		},
		[35] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990102,
				positionVInput = {
					-390.23,
					165.24,
					1227.83
				},
				rotationVInput = {
					0,
					250.97,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -111688092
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
		[36] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990103,
				positionVInput = {
					-388.46,
					165.24,
					1221.6
				},
				rotationVInput = {
					0,
					291.47,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1714935642
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 37,
						portId = "In"
					}
				}
			}
		},
		[37] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990104,
				positionVInput = {
					-387.85,
					165.24,
					1226.43
				},
				rotationVInput = {
					0,
					249.01,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -96875651
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 38,
						portId = "In"
					}
				}
			}
		},
		[38] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990105,
				positionVInput = {
					-387.75,
					165.24,
					1223.29
				},
				rotationVInput = {
					0,
					301.85,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -263912010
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
		[39] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990106,
				positionVInput = {
					-389.65,
					165.24,
					1226.28
				},
				rotationVInput = {
					0,
					249.82,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1191317739
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 40,
						portId = "In"
					}
				}
			}
		},
		[40] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990107,
				positionVInput = {
					-389.46,
					165.24,
					1224.1
				},
				rotationVInput = {
					0,
					271.75,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1919214310
			},
			flowIn = {
				In = 0
			}
		},
		[41] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990094,
				positionVInput = {
					-388.897,
					165.95,
					1225.025
				},
				rotationVInput = {
					0,
					262.594,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1187243899
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 42,
						portId = "In"
					}
				}
			}
		},
		[42] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = -1187243899,
				defaultTransStateVInput = "Behav_HappyLoop",
				playableStateVInput = "Behav_HappyStart"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 990094,
				processingTime = 0,
				aniStateList = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[43] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-397.127,
					167.969,
					1222.106
				},
				rotationVInput = {
					11.5,
					70.436,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 757,
				fStop = 5.44,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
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
		[44] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-397.272,
					173.133,
					1216.288
				},
				rotationVInput = {
					31.267,
					44.137,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[45] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-391.345,
					165.25,
					1224.666
				},
				rotationVInput = {
					0,
					80.405,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1541445059
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 46,
						portId = "In"
					}
				}
			}
		},
		[46] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-393.705,
					165.049,
					1224.036
				},
				rotationVInput = {
					0,
					95.656,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1143763411
			},
			flowIn = {
				In = 0
			}
		},
		[47] = {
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
						nodeId = 60,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 48,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 62,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 58,
						portId = "In"
					}
				}
			}
		},
		[48] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-1829.381,
					26.003,
					1444.932
				},
				rotationVInput = {
					0,
					197.426,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -989505828
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 49,
						portId = "In"
					}
				}
			}
		},
		[49] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					-1829.785,
					26.003,
					1445.387
				},
				rotationVInput = {
					0,
					182.718,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -415407774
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
		[50] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-1828.551,
					26.003,
					1444.1
				},
				rotationVInput = {
					0,
					270.041,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -669799096
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 51,
						portId = "In"
					}
				}
			}
		},
		[51] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990011,
				positionVInput = {
					-1827.739,
					26.003,
					1443.481
				},
				rotationVInput = {
					0,
					286.243,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -24899292
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 52,
						portId = "In"
					}
				}
			}
		},
		[52] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990102,
				positionVInput = {
					-1830.07,
					26,
					1441.19
				},
				rotationVInput = {
					0,
					17.11,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -111688092
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 53,
						portId = "In"
					}
				}
			}
		},
		[53] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990103,
				positionVInput = {
					-1830.99,
					26,
					1443.82
				},
				rotationVInput = {
					0,
					66.43,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1714935642
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 54,
						portId = "In"
					}
				}
			}
		},
		[54] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990104,
				positionVInput = {
					-1831.72,
					26,
					1441.33
				},
				rotationVInput = {
					0,
					61.79,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -96875651
			},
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990105,
				positionVInput = {
					-1832.71,
					26,
					1442.79
				},
				rotationVInput = {
					0,
					76.72,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -263912010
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990106,
				positionVInput = {
					-1833.3,
					26,
					1444.85
				},
				rotationVInput = {
					0,
					76.94,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1191317739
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990107,
				positionVInput = {
					-1828.47,
					26,
					1441.64
				},
				rotationVInput = {
					0,
					17.11,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1919214310
			},
			flowIn = {
				In = 0
			}
		},
		[58] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990094,
				positionVInput = {
					-1831.267,
					26.7,
					1442.704
				},
				rotationVInput = {
					0,
					55.024,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1187243899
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
		[59] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = -1187243899,
				defaultTransStateVInput = "Behav_HappyLoop",
				playableStateVInput = "Behav_HappyStart"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 990094,
				processingTime = 0,
				aniStateList = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[60] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1825.323,
					28.719,
					1449.1
				},
				rotationVInput = {
					11.5,
					222.866,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 757,
				fStop = 5.44,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 61,
						portId = "In"
					}
				}
			}
		},
		[61] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1827.887,
					33.883,
					1454.324
				},
				rotationVInput = {
					31.267,
					196.567,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[62] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-1829.264,
					26,
					1444.154
				},
				rotationVInput = {
					0,
					232.835,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1541445059
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 63,
						portId = "In"
					}
				}
			}
		},
		[63] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-1827.463,
					25.799,
					1445.806
				},
				rotationVInput = {
					0,
					248.086,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1143763411
			},
			flowIn = {
				In = 0
			}
		},
		[64] = {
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
						nodeId = 77,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 65,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 79,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 75,
						portId = "In"
					}
				}
			}
		},
		[65] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-868.06,
					132.803,
					1050.823
				},
				rotationVInput = {
					0,
					309.686,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -989505828
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 66,
						portId = "In"
					}
				}
			}
		},
		[66] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					-867.486,
					132.803,
					1051.024
				},
				rotationVInput = {
					0,
					294.978,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -415407774
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 67,
						portId = "In"
					}
				}
			}
		},
		[67] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-869.145,
					132.803,
					1050.37
				},
				rotationVInput = {
					0,
					22.301,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -669799096
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 68,
						portId = "In"
					}
				}
			}
		},
		[68] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990011,
				positionVInput = {
					-870.025,
					132.803,
					1049.853
				},
				rotationVInput = {
					0,
					38.503,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -24899292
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990102,
				positionVInput = {
					-871.58,
					132.79,
					1051.33
				},
				rotationVInput = {
					0,
					164.6,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -111688092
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
		[70] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990103,
				positionVInput = {
					-871.94,
					132.79,
					1052.97
				},
				rotationVInput = {
					0,
					135.27,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1714935642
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990104,
				positionVInput = {
					-870.06,
					132.79,
					1053.88
				},
				rotationVInput = {
					0,
					163.3,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -96875651
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 72,
						portId = "In"
					}
				}
			}
		},
		[72] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990105,
				positionVInput = {
					-866.63,
					132.79,
					1052.76
				},
				rotationVInput = {
					0,
					215.29,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -263912010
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990106,
				positionVInput = {
					-868.33,
					132.79,
					1054.63
				},
				rotationVInput = {
					0,
					171.75,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1191317739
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990107,
				positionVInput = {
					-866.6,
					132.79,
					1054.33
				},
				rotationVInput = {
					0,
					194.68,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1919214310
			},
			flowIn = {
				In = 0
			}
		},
		[75] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990094,
				positionVInput = {
					-869.408,
					133.5,
					1053.412
				},
				rotationVInput = {
					0,
					167.284,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1187243899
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
		[76] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = -1187243899,
				defaultTransStateVInput = "Behav_HappyLoop",
				playableStateVInput = "Behav_HappyStart"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 990094,
				processingTime = 0,
				aniStateList = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[77] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-865.741,
					135.519,
					1045.488
				},
				rotationVInput = {
					11.5,
					335.126,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 757,
				fStop = 5.44,
				cameraId = 91619606,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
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
		[78] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-859.934,
					140.683,
					1045.882
				},
				rotationVInput = {
					31.267,
					308.827,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91619593,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[79] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-868.825,
					132.8,
					1051.009
				},
				rotationVInput = {
					0,
					345.095,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1541445059
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 80,
						portId = "In"
					}
				}
			}
		},
		[80] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-867.979,
					132.599,
					1048.717
				},
				rotationVInput = {
					0,
					0.346,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1143763411
			},
			flowIn = {
				In = 0
			}
		},
		[81] = {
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
						nodeId = 94,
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
						nodeId = 96,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 92,
						portId = "In"
					}
				}
			}
		},
		[82] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					72.89,
					119.713,
					684.95
				},
				rotationVInput = {
					0,
					84.316,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -989505828
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 83,
						portId = "In"
					}
				}
			}
		},
		[83] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					72.63,
					119.713,
					684.4
				},
				rotationVInput = {
					0,
					69.608,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -415407774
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					73.33,
					119.713,
					686.04
				},
				rotationVInput = {
					0,
					156.931,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -669799096
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 85,
						portId = "In"
					}
				}
			}
		},
		[85] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990011,
				positionVInput = {
					73.58,
					119.713,
					687.03
				},
				rotationVInput = {
					0,
					173.133,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -24899292
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 86,
						portId = "In"
					}
				}
			}
		},
		[86] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990102,
				positionVInput = {
					75.87,
					119.71,
					686.98
				},
				rotationVInput = {
					0,
					289.59,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -111688092
			},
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
		[87] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990103,
				positionVInput = {
					76.62,
					119.71,
					685.35
				},
				rotationVInput = {
					0,
					275.95,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1714935642
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 88,
						portId = "In"
					}
				}
			}
		},
		[88] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990104,
				positionVInput = {
					75.29,
					119.71,
					682.71
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -96875651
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
		[89] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990105,
				positionVInput = {
					75.18,
					119.71,
					684.85
				},
				rotationVInput = {
					0,
					348.8,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -263912010
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 90,
						portId = "In"
					}
				}
			}
		},
		[90] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990106,
				positionVInput = {
					77.15,
					119.71,
					683.62
				},
				rotationVInput = {
					0,
					304.74,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1191317739
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 91,
						portId = "In"
					}
				}
			}
		},
		[91] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990107,
				positionVInput = {
					73.58,
					119.71,
					682.44
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1919214310
			},
			flowIn = {
				In = 0
			}
		},
		[92] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990094,
				positionVInput = {
					75.68,
					120.41,
					684.09
				},
				rotationVInput = {
					0,
					301.914,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1187243899
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 93,
						portId = "In"
					}
				}
			}
		},
		[93] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = -1187243899,
				defaultTransStateVInput = "Behav_HappyLoop",
				playableStateVInput = "Behav_HappyStart"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 990094,
				processingTime = 0,
				aniStateList = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[94] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					67.464,
					122.429,
					687.047
				},
				rotationVInput = {
					11.5,
					109.756,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 757,
				fStop = 5.44,
				cameraId = 91620665,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 95,
						portId = "In"
					}
				}
			}
		},
		[95] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					63.665,
					127.593,
					682.638
				},
				rotationVInput = {
					31.267,
					83.457,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91620666,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[96] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					73.559,
					119.71,
					685.363
				},
				rotationVInput = {
					0,
					119.725,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1541445059
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 97,
						portId = "In"
					}
				}
			}
		},
		[97] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				positionVInput = {
					71.334,
					119.509,
					686.372
				},
				rotationVInput = {
					0,
					134.976,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1143763411
			},
			flowIn = {
				In = 0
			}
		},
		[98] = {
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
						nodeId = 99,
						portId = "In"
					}
				}
			}
		},
		[99] = {
			kind = 23,
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						nodeId = 100,
						portId = "In"
					}
				}
			}
		},
		[100] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527108,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
				skipTime = 0,
				npcStaticId = -1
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
						nodeId = 189,
						portId = "In"
					}
				}
			}
		},
		[101] = {
			kind = 7,
			fields = {
				dialogueId = 6527109
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 102,
						portId = "In"
					}
				}
			}
		},
		[102] = {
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
						nodeId = 103,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 188,
						portId = "In"
					}
				}
			}
		},
		[103] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527111,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 104,
						portId = "In"
					}
				}
			}
		},
		[104] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527112,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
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
				portCount = 3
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
						nodeId = 172,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 173,
						portId = "In"
					}
				}
			}
		},
		[106] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527113,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 11.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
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
				},
				["1"] = {
					{
						nodeId = 169,
						portId = "In"
					}
				}
			}
		},
		[107] = {
			kind = 7,
			fields = {
				dialogueId = 6527114
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 108,
						portId = "In"
					}
				}
			}
		},
		[108] = {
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
						nodeId = 109,
						portId = "In"
					}
				}
			}
		},
		[109] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527116,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				skipTime = 0,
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
		[110] = {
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
						nodeId = 111,
						portId = "In"
					}
				}
			}
		},
		[111] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527118,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 112,
						portId = "In"
					}
				}
			}
		},
		[112] = {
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
						nodeId = 113,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 165,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 166,
						portId = "In"
					}
				}
			}
		},
		[113] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527119,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 7.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 114,
						portId = "In"
					}
				}
			}
		},
		[114] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527120,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 115,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 157,
						portId = "In"
					}
				}
			}
		},
		[115] = {
			kind = 7,
			fields = {
				dialogueId = 6527121
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 116,
						portId = "In"
					}
				}
			}
		},
		[116] = {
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
						nodeId = 117,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 141,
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
		[117] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527123,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 118,
						portId = "In"
					}
				}
			}
		},
		[118] = {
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
						nodeId = 119,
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
		[119] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527124,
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
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 120,
						portId = "In"
					}
				}
			}
		},
		[120] = {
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
						nodeId = 121,
						portId = "In"
					}
				}
			}
		},
		[121] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527128,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 7.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 122,
						portId = "In"
					}
				}
			}
		},
		[122] = {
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
						nodeId = 123,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 130,
						portId = "In"
					}
				}
			}
		},
		[123] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527129,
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
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 124,
						portId = "In"
					}
				}
			}
		},
		[124] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527130,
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
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 125,
						portId = "In"
					}
				}
			}
		},
		[125] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 126,
						portId = "In"
					}
				}
			}
		},
		[126] = {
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
						nodeId = 127,
						portId = "In"
					}
				}
			}
		},
		[127] = {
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
						nodeId = 128,
						portId = "In"
					}
				}
			}
		},
		[128] = {
			kind = 21,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 129,
						portId = "In"
					}
				}
			}
		},
		[129] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						nodeId = 1,
						portId = "End"
					}
				}
			}
		},
		[130] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000100
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 131,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 139,
						portId = "In"
					}
				}
			}
		},
		[131] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000101
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 132,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 138,
						portId = "In"
					}
				}
			}
		},
		[132] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000102
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 133,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 137,
						portId = "In"
					}
				}
			}
		},
		[133] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000103
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 134,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 136,
						portId = "In"
					}
				}
			}
		},
		[134] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3003104
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				True = {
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
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					-1061.375,
					108.888,
					565.972
				},
				rotationVInput = {
					32.643,
					217.487,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 673,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[136] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					-392.829,
					171.918,
					1216.468
				},
				rotationVInput = {
					32.643,
					29.527,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 673,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[137] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					-1831.742,
					32.668,
					1452.109
				},
				rotationVInput = {
					32.643,
					181.957,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 673,
				fStop = 4,
				cameraId = 91620142,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[138] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					-860.524,
					139.468,
					1050.29
				},
				rotationVInput = {
					32.643,
					294.217,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 673,
				fStop = 4,
				cameraId = 91619592,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[139] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					67.216,
					126.378,
					679.962
				},
				rotationVInput = {
					32.643,
					68.847,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 673,
				fStop = 4,
				cameraId = 91620667,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[140] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				animationLayerVInput = 4,
				defaultTransStateVInput = "Behav_HappyLoop",
				staticIdVInput = 2,
				playableStateVInput = "TalkUpper_Deny_Start"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 0,
				templateId = 303,
				processingTime = 0,
				aniStateList = {
					"TalkUpper_Deny_Start",
					"TalkUpper_Deny_Loop",
					"TalkUpper_Deny_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[141] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = -1187243899,
				defaultTransStateVInput = "Behav_HappyLoop",
				playableStateVInput = "EnvBehav_ScreenShowStart"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 990094,
				processingTime = 0,
				aniStateList = {
					"EnvBehav_ScreenShowStart",
					"EnvBehav_ScreenShowLoop",
					"EnvBehav_ScreenShowEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[142] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000100
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 143,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 155,
						portId = "In"
					}
				}
			}
		},
		[143] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000101
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 144,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 153,
						portId = "In"
					}
				}
			}
		},
		[144] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000102
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 145,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 151,
						portId = "In"
					}
				}
			}
		},
		[145] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000103
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 146,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 149,
						portId = "In"
					}
				}
			}
		},
		[146] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3003104
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				True = {
					{
						nodeId = 147,
						portId = "In"
					}
				}
			}
		},
		[147] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1068.031,
					104.101,
					559.654
				},
				rotationVInput = {
					10.985,
					112.464,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 410,
				fStop = 10,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 148,
						portId = "In"
					}
				}
			}
		},
		[148] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1068.031,
					104.101,
					559.654
				},
				rotationVInput = {
					12.36,
					112.807,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[149] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-387.112,
					167.131,
					1223.646
				},
				rotationVInput = {
					10.985,
					284.504,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 410,
				fStop = 10,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 150,
						portId = "In"
					}
				}
			}
		},
		[150] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-387.112,
					167.131,
					1223.646
				},
				rotationVInput = {
					12.36,
					284.847,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[151] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1833.488,
					27.881,
					1443.099
				},
				rotationVInput = {
					10.985,
					76.934,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 410,
				fStop = 10,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 152,
						portId = "In"
					}
				}
			}
		},
		[152] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1833.488,
					27.881,
					1443.099
				},
				rotationVInput = {
					12.36,
					77.277,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[153] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-868.201,
					134.681,
					1055.318
				},
				rotationVInput = {
					10.985,
					189.194,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 410,
				fStop = 10,
				cameraId = 91619607,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 154,
						portId = "In"
					}
				}
			}
		},
		[154] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-868.201,
					134.681,
					1055.318
				},
				rotationVInput = {
					12.36,
					189.537,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91619609,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[155] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					76.188,
					121.591,
					681.892
				},
				rotationVInput = {
					10.985,
					323.824,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 410,
				fStop = 10,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 156,
						portId = "In"
					}
				}
			}
		},
		[156] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					76.188,
					121.591,
					681.892
				},
				rotationVInput = {
					12.36,
					324.167,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[157] = {
			kind = 7,
			fields = {
				dialogueId = 6527122
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 158,
						portId = "In"
					}
				}
			}
		},
		[158] = {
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
						nodeId = 159,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 164,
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
		[159] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527125,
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
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 160,
						portId = "In"
					}
				}
			}
		},
		[160] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527126,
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
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 161,
						portId = "In"
					}
				}
			}
		},
		[161] = {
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
						nodeId = 162,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 163,
						portId = "In"
					}
				}
			}
		},
		[162] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527127,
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
				skipTime = 0,
				npcStaticId = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 120,
						portId = "In"
					}
				}
			}
		},
		[163] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				animationLayerVInput = 4,
				defaultTransStateVInput = "Behav_HappyLoop",
				staticIdVInput = -1541445059,
				playableStateVInput = "TalkUpper_Like_Start"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 0,
				processingTime = 0,
				aniStateList = {
					"TalkUpper_Like_Start",
					"TalkUpper_Like_Loop",
					"TalkUpper_Like_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[164] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = -1187243899,
				defaultTransStateVInput = "Behav_HappyLoop",
				playableStateVInput = "Behav_CryStart"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 990094,
				processingTime = 0,
				aniStateList = {
					"Behav_CryStart",
					"Behav_CryLoop",
					"Behav_CryEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[165] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = -1187243899,
				defaultTransStateVInput = "Behav_HappyLoop",
				playableStateVInput = "Behav_HappyStart"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 990094,
				processingTime = 0,
				aniStateList = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[166] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1541445059,
				lookAtEntityStaticIdVInput = -1187243899
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 167,
						portId = "In"
					}
				}
			}
		},
		[167] = {
			kind = 15,
			inputs = {
				staticIdVInput = -669799096,
				lookAtEntityStaticIdVInput = -1187243899
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 168,
						portId = "In"
					}
				}
			}
		},
		[168] = {
			kind = 15,
			inputs = {
				staticIdVInput = -989505828,
				lookAtEntityStaticIdVInput = -1187243899
			},
			flowIn = {
				In = 0
			}
		},
		[169] = {
			kind = 7,
			fields = {
				dialogueId = 6527115
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 170,
						portId = "In"
					}
				}
			}
		},
		[170] = {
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
						nodeId = 171,
						portId = "In"
					}
				}
			}
		},
		[171] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527117,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = -1,
				matchAudioDuration = true,
				duration = 11.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				skipTime = 0,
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
		[172] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = -1187243899,
				defaultTransStateVInput = "Behav_HappyLoop",
				playableStateVInput = "Behav_AngryStart"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 990094,
				processingTime = 0,
				aniStateList = {
					"Behav_AngryStart",
					"Behav_AngryLoop",
					"Behav_AngryEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[173] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000100
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 174,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 186,
						portId = "In"
					}
				}
			}
		},
		[174] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000101
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 175,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 184,
						portId = "In"
					}
				}
			}
		},
		[175] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000102
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 176,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 182,
						portId = "In"
					}
				}
			}
		},
		[176] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000103
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 177,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 180,
						portId = "In"
					}
				}
			}
		},
		[177] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3003104
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				True = {
					{
						nodeId = 178,
						portId = "In"
					}
				}
			}
		},
		[178] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1064.562,
					103.519,
					559.439
				},
				rotationVInput = {
					1.668,
					233.983,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 225,
				fStop = 8,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 179,
						portId = "In"
					}
				}
			}
		},
		[179] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1064.682,
					103.569,
					559.799
				},
				rotationVInput = {
					2.699,
					226.592,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[180] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-390.577,
					166.549,
					1223.379
				},
				rotationVInput = {
					1.668,
					46.023,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 225,
				fStop = 8,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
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
				blendTimeVInput = 20,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-390.409,
					166.599,
					1223.039
				},
				rotationVInput = {
					2.699,
					38.632,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[182] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1830.54,
					27.299,
					1444.94
				},
				rotationVInput = {
					1.668,
					198.453,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 225,
				fStop = 8,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 183,
						portId = "In"
					}
				}
			}
		},
		[183] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1830.846,
					27.349,
					1445.163
				},
				rotationVInput = {
					2.699,
					191.062,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[184] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-867.615,
					134.099,
					1051.892
				},
				rotationVInput = {
					1.668,
					310.713,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 225,
				fStop = 8,
				cameraId = 91619599,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 185,
						portId = "In"
					}
				}
			}
		},
		[185] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-867.292,
					134.149,
					1052.091
				},
				rotationVInput = {
					2.699,
					303.322,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91619602,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[186] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					73.338,
					121.009,
					683.882
				},
				rotationVInput = {
					1.668,
					85.343,
					0
				}
			},
			fields = {
				openDof = true,
				focalDistance = 225,
				fStop = 8,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 187,
						portId = "In"
					}
				}
			}
		},
		[187] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					73.253,
					121.059,
					683.512
				},
				rotationVInput = {
					2.699,
					77.952,
					0
				}
			},
			fields = {
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0
			},
			flowIn = {
				In = 0
			}
		},
		[188] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				staticIdVInput = -1187243899,
				defaultTransStateVInput = "Behav_HappyLoop",
				playableStateVInput = "Behav_CryStart"
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 990094,
				processingTime = 0,
				aniStateList = {
					"Behav_CryStart",
					"Behav_CryLoop",
					"Behav_CryEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[189] = {
			kind = 7,
			fields = {
				dialogueId = 6527110
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 102,
						portId = "In"
					}
				}
			}
		}
	}
}
