-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91636027.lua

return {
	startNodeId = 4,
	dialogueId = 91636027,
	schema = 1,
	nodes = {
		[3] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[4] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						nodeId = 6,
						portId = "In"
					}
				}
			}
		},
		[5] = {
			kind = 27,
			fields = {
				uid = 121,
				param = {
					8703001,
					0,
					{
						0,
						0,
						0
					},
					{
						0,
						0,
						0
					},
					{
						0,
						0,
						0
					},
					true,
					false,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				CloseOut = {
					{
						nodeId = 8,
						portId = "In"
					}
				}
			}
		},
		[6] = {
			kind = 11,
			fields = {
				modeInfo = {
					pauseNearbyMonsterAI = true,
					hideAllUI = true,
					blockEvent = false,
					modeType = 1,
					showHud = true,
					hideInteractionSign = true,
					blockCameraZoom = false,
					hideTopLogo = true,
					hideMarkShare = true,
					enhanceAmbientIntensity = true,
					exitCatchMode = false,
					resetAllActions = false,
					disableSpaceFollow = true,
					applyStateConflict = false,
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
						quest = false,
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
				Out = {
					{
						nodeId = 5,
						portId = "In"
					}
				}
			}
		},
		[8] = {
			kind = 10,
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
		[9] = {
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
						nodeId = 3,
						portId = "End"
					}
				}
			}
		}
	}
}
