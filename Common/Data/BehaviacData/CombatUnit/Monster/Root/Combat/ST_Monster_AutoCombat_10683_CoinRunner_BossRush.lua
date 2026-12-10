-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\CombatUnit\\Monster\\Root\\Combat\\ST_Monster_AutoCombat_10683_CoinRunner_BossRush.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local ST_Monster_AutoCombat_10683_CoinRunner_BossRush = {
	behavior = {
		version = 55,
		useForRoute = false,
		agenttype = "PuppetAgent",
		name = "CombatUnit/Monster/Root/Combat/ST_Monster_AutoCombat_10683_CoinRunner_BossRush",
		properties = {},
		pars = {
			{
				value = "0",
				type = "int",
				name = "CoinTarget",
				const = 0
			},
			{
				value = "0",
				type = "int",
				name = "MasterId",
				const = 0
			}
		},
		attachments = {},
		node = {
			class = "DecoratorLoop",
			id = "1",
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
						class = "Selector",
						id = "2",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									class = "Sequence",
									id = "3",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												class = "Condition",
												id = "6",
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
												class = "Action",
												id = "16",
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
												class = "Action",
												id = "21",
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
									class = "Sequence",
									id = "18",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												class = "Condition",
												id = "20",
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
												class = "Action",
												id = "22",
												properties = {
													{
														Method = {
															func = "castSkill",
															params = {
																{
																	const = 0
																},
																{
																	const = 16811420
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
										},
										{
											node = {
												class = "Action",
												id = "23",
												properties = {
													{
														Method = {
															func = "sendMessageToTrigger",
															params = {
																{
																	field = "selfId"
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
										}
									}
								}
							},
							{
								node = {
									class = "Sequence",
									id = "17",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												class = "Condition",
												id = "19",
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
												class = "Assignment",
												id = "7",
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
												class = "Condition",
												id = "8",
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
												class = "Action",
												id = "9",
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
									class = "Sequence",
									id = "4",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												class = "Condition",
												id = "10",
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
												class = "Assignment",
												id = "11",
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
												class = "Condition",
												id = "12",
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
												class = "Action",
												id = "13",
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
									class = "Action",
									id = "5",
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

return ST_Monster_AutoCombat_10683_CoinRunner_BossRush
