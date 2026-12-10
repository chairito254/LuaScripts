-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\CombatUnit\\Monster\\Root\\Combat\\ST_Monster_AutoCombat_10683_CoinRunner.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local ST_Monster_AutoCombat_10683_CoinRunner = {
	behavior = {
		version = 57,
		agenttype = "PuppetAgent",
		name = "CombatUnit/Monster/Root/Combat/ST_Monster_AutoCombat_10683_CoinRunner",
		useForRoute = false,
		properties = {},
		pars = {
			{
				type = "int",
				const = 0,
				name = "CoinTarget",
				value = "0"
			},
			{
				type = "int",
				const = 0,
				name = "MasterId",
				value = "0"
			}
		},
		attachments = {},
		node = {
			id = "1",
			class = "DecoratorLoop",
			properties = {
				{
					Count = {
						const = -1
					}
				},
				{
					DecorateWhenChildEnds = "true"
				},
				{
					DoneWithinFrame = "false"
				}
			},
			attachments = {},
			children = {
				{
					node = {
						id = "2",
						class = "Selector",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									id = "3",
									class = "Sequence",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												id = "6",
												class = "Condition",
												properties = {
													{
														Operator = "Equal"
													},
													{
														Opl = {
															func = "getEntityCacheValue",
															params = {
																{
																	const = "Boss10683CoinPhase"
																}
															}
														}
													},
													{
														Opr = {
															const = 1
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "16",
												class = "Action",
												properties = {
													{
														Method = {
															func = "playSleAnimationOnce",
															params = {
																{
																	const = "Behav_LoveStart"
																},
																{
																	const = "Behav_LoveLoop"
																},
																{
																	const = "Behav_LoveEnd"
																},
																{
																	const = ""
																}
															}
														}
													},
													{
														ResultOption = "BT_INVALID"
													},
													{
														ResultResumeOption = "BT_ResumeSelf"
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "21",
												class = "Action",
												properties = {
													{
														Method = {
															func = "setEntityCacheValue",
															params = {
																{
																	const = "Boss10683CoinPhase"
																},
																{
																	const = 3
																}
															}
														}
													},
													{
														ResultOption = "BT_INVALID"
													},
													{
														ResultResumeOption = "BT_None"
													}
												},
												attachments = {},
												children = {}
											}
										}
									}
								}
							},
							{
								node = {
									id = "18",
									class = "Sequence",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												id = "20",
												class = "Condition",
												properties = {
													{
														Operator = "Equal"
													},
													{
														Opl = {
															func = "getEntityCacheValue",
															params = {
																{
																	const = "Boss10683CoinPhase"
																}
															}
														}
													},
													{
														Opr = {
															const = 4
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "23",
												class = "Action",
												properties = {
													{
														Method = {
															func = "sendMessageToTrigger",
															params = {
																{
																	const = 0
																},
																{
																	const = 1068302
																}
															}
														}
													},
													{
														ResultOption = "BT_INVALID"
													},
													{
														ResultResumeOption = "BT_None"
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "22",
												class = "Action",
												properties = {
													{
														Method = {
															func = "castSkill",
															params = {
																{
																	const = 0
																},
																{
																	const = 16811400
																},
																{
																	const = false
																},
																{
																	const = 0
																},
																{
																	const = false
																},
																{
																	const = BaseEnum.CastAbilitySourceType.Normal
																}
															}
														}
													},
													{
														ResultOption = "BT_INVALID"
													},
													{
														ResultResumeOption = "BT_ResumeSelf"
													}
												},
												attachments = {},
												children = {}
											}
										}
									}
								}
							},
							{
								node = {
									id = "17",
									class = "Sequence",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												id = "19",
												class = "Condition",
												properties = {
													{
														Operator = "Equal"
													},
													{
														Opl = {
															func = "getEntityCacheValue",
															params = {
																{
																	const = "Boss10683CoinPhase"
																}
															}
														}
													},
													{
														Opr = {
															const = 3
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "7",
												class = "Assignment",
												properties = {
													{
														CastRight = "false"
													},
													{
														Opl = {
															field = "MasterId"
														}
													},
													{
														Opr = {
															func = "getMasterId"
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "8",
												class = "Condition",
												properties = {
													{
														Operator = "Greater"
													},
													{
														Opl = {
															field = "MasterId"
														}
													},
													{
														Opr = {
															const = 0
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "9",
												class = "Action",
												properties = {
													{
														Method = {
															func = "moveToTarget",
															params = {
																{
																	field = "MasterId"
																},
																{
																	const = 3
																},
																{
																	const = 2
																},
																{
																	const = true
																},
																{
																	const = false
																},
																{
																	const = true
																},
																{
																	const = 0
																},
																{
																	const = BaseEnum.MoveUpdateLevel.Slow
																},
																{
																	const = BaseEnum.PathFindType.Auto
																},
																{
																	const = BaseEnum.SpeedRateType.Mid
																},
																{
																	const = 0
																},
																{
																	const = false
																}
															}
														}
													},
													{
														ResultOption = "BT_INVALID"
													},
													{
														ResultResumeOption = "BT_ResumeSelf"
													}
												},
												attachments = {},
												children = {}
											}
										}
									}
								}
							},
							{
								node = {
									id = "4",
									class = "Sequence",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												id = "10",
												class = "Condition",
												properties = {
													{
														Operator = "Equal"
													},
													{
														Opl = {
															func = "getEntityCacheValue",
															params = {
																{
																	const = "Boss10683CoinPhase"
																}
															}
														}
													},
													{
														Opr = {
															const = 0
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "11",
												class = "Assignment",
												properties = {
													{
														CastRight = "false"
													},
													{
														Opl = {
															field = "CoinTarget"
														}
													},
													{
														Opr = {
															func = "getEntityCacheValue",
															params = {
																{
																	const = "Boss10683CoinId"
																}
															}
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "12",
												class = "Condition",
												properties = {
													{
														Operator = "Greater"
													},
													{
														Opl = {
															field = "CoinTarget"
														}
													},
													{
														Opr = {
															const = 0
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "13",
												class = "Action",
												properties = {
													{
														Method = {
															func = "moveToTarget",
															params = {
																{
																	field = "CoinTarget"
																},
																{
																	const = 0.1
																},
																{
																	const = 10
																},
																{
																	const = true
																},
																{
																	const = false
																},
																{
																	const = true
																},
																{
																	const = 0
																},
																{
																	const = BaseEnum.MoveUpdateLevel.Slow
																},
																{
																	const = BaseEnum.PathFindType.Auto
																},
																{
																	const = BaseEnum.SpeedRateType.Mid
																},
																{
																	const = 0
																},
																{
																	const = false
																}
															}
														}
													},
													{
														ResultOption = "BT_INVALID"
													},
													{
														ResultResumeOption = "BT_ResumeSelf"
													}
												},
												attachments = {},
												children = {}
											}
										}
									}
								}
							},
							{
								node = {
									id = "5",
									class = "Action",
									properties = {
										{
											Method = {
												func = "waitTime",
												params = {
													{
														const = 0.1
													}
												}
											}
										},
										{
											ResultOption = "BT_INVALID"
										},
										{
											ResultResumeOption = "BT_ResumeSelf"
										}
									},
									attachments = {},
									children = {}
								}
							}
						}
					}
				}
			}
		}
	}
}

return ST_Monster_AutoCombat_10683_CoinRunner
