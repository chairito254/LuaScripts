-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\ParmonBehaviorTree\\SubTree\\_Wild\\10421_Malangel\\PBT_Wild_10421_LoveFollow.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local PBT_Wild_10421_LoveFollow = {
	behavior = {
		agenttype = "CombatAgent",
		name = "ParmonBehaviorTree/SubTree/_Wild/10421_Malangel/PBT_Wild_10421_LoveFollow",
		version = 41,
		useForRoute = false,
		properties = {},
		pars = {
			{
				value = "0",
				type = "int",
				name = "tTarget",
				const = 0
			},
			{
				value = "0",
				type = "float",
				name = "tFollowStopDist",
				const = 0
			},
			{
				value = "0",
				type = "float",
				name = "tLoveTime",
				const = 0
			}
		},
		attachments = {},
		node = {
			id = "84",
			class = "Sequence",
			properties = {},
			attachments = {},
			children = {
				{
					node = {
						id = "69",
						class = "Action",
						properties = {
							{
								Method = {
									func = "startTimer",
									params = {
										{
											const = "LoveTime"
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
						id = "87",
						class = "Parallel",
						properties = {
							{
								ChildFinishPolicy = "CHILDFINISH_LOOP"
							},
							{
								ExitPolicy = "EXIT_ABORT_RUNNINGSIBLINGS"
							},
							{
								FailurePolicy = "FAIL_ON_ALL"
							},
							{
								SuccessPolicy = "SUCCEED_ON_ONE"
							}
						},
						attachments = {},
						children = {
							{
								node = {
									id = "88",
									class = "Selector",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												id = "71",
												class = "Sequence",
												properties = {},
												attachments = {
													{
														id = "135",
														transition = false,
														class = "Precondition",
														precondition = true,
														effector = false,
														properties = {
															{
																BinaryOperator = "And"
															},
															{
																Operator = "Greater"
															},
															{
																Opl = {
																	func = "getTimerValue",
																	params = {
																		{
																			const = "LoveTime"
																		}
																	}
																}
															},
															{
																Opr2 = {
																	const = 16
																}
															},
															{
																Phase = "Both"
															}
														}
													}
												},
												children = {
													{
														node = {
															id = "80",
															class = "Noop",
															properties = {},
															attachments = {},
															children = {}
														}
													}
												}
											}
										},
										{
											node = {
												id = "67",
												class = "Sequence",
												properties = {},
												attachments = {
													{
														id = "135",
														transition = false,
														class = "Precondition",
														precondition = true,
														effector = false,
														properties = {
															{
																BinaryOperator = "And"
															},
															{
																Operator = "Greater"
															},
															{
																Opl = {
																	func = "getTimerValue",
																	params = {
																		{
																			const = "LoveTime"
																		}
																	}
																}
															},
															{
																Opr2 = {
																	field = "tLoveTime"
																}
															},
															{
																Phase = "Both"
															}
														}
													},
													{
														id = "86",
														transition = false,
														class = "Precondition",
														precondition = true,
														effector = false,
														properties = {
															{
																BinaryOperator = "And"
															},
															{
																Operator = "Less"
															},
															{
																Opl = {
																	func = "getDistByTgt",
																	params = {
																		{
																			field = "tTarget"
																		},
																		{
																			const = false
																		},
																		{
																			const = false
																		},
																		{
																			const = 0
																		}
																	}
																}
															},
															{
																Opr2 = {
																	const = 2.5
																}
															},
															{
																Phase = "Both"
															}
														}
													}
												},
												children = {
													{
														node = {
															id = "85",
															class = "Action",
															properties = {
																{
																	Method = {
																		func = "cleanTimer",
																		params = {
																			{
																				const = "LoveTime"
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
															id = "73",
															class = "Action",
															properties = {
																{
																	Method = {
																		func = "sendMessageToTrigger",
																		params = {
																			{
																				field = "selfId"
																			},
																			{
																				const = 1042102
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
															id = "72",
															class = "Action",
															properties = {
																{
																	Method = {
																		func = "enterCombat",
																		params = {
																			{
																				field = "tTarget"
																			}
																		}
																	}
																},
																{
																	ResultOption = "BT_SUCCESS"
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
										}
									}
								}
							},
							{
								node = {
									id = "81",
									class = "DecoratorLoop",
									properties = {
										{
											Count = {
												const = -1
											}
										},
										{
											DecorateWhenChildEnds = "false"
										},
										{
											DoneWithinFrame = "false"
										}
									},
									attachments = {},
									children = {
										{
											node = {
												id = "78",
												class = "Sequence",
												properties = {},
												attachments = {},
												children = {
													{
														node = {
															id = "79",
															class = "Action",
															properties = {
																{
																	Method = {
																		func = "showEmojiBubble",
																		params = {
																			{
																				const = "Happy"
																			},
																			{
																				const = 3
																			},
																			{
																				const = false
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
																	ResultResumeOption = "BT_None"
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															id = "74",
															class = "IfElse",
															properties = {},
															attachments = {},
															children = {
																{
																	node = {
																		id = "75",
																		class = "Condition",
																		properties = {
																			{
																				Operator = "Greater"
																			},
																			{
																				Opl = {
																					func = "getDistByTgt",
																					params = {
																						{
																							field = "tTarget"
																						},
																						{
																							const = false
																						},
																						{
																							const = false
																						},
																						{
																							const = 0
																						}
																					}
																				}
																			},
																			{
																				Opr = {
																					field = "tFollowStopDist"
																				}
																			}
																		},
																		attachments = {},
																		children = {}
																	}
																},
																{
																	node = {
																		id = "76",
																		class = "Action",
																		properties = {
																			{
																				Method = {
																					func = "moveToTarget",
																					params = {
																						{
																							field = "tTarget"
																						},
																						{
																							field = "tFollowStopDist"
																						},
																						{
																							const = 5
																						},
																						{
																							const = false
																						},
																						{
																							const = true
																						},
																						{
																							const = false
																						},
																						{
																							const = 0
																						},
																						{
																							const = BaseEnum.MoveUpdateLevel.VeryFast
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
																},
																{
																	node = {
																		id = "89",
																		class = "Sequence",
																		properties = {},
																		attachments = {},
																		children = {
																			{
																				node = {
																					id = "92",
																					class = "Action",
																					properties = {
																						{
																							Method = {
																								func = "moveAroundTarget",
																								params = {
																									{
																										field = "tTarget"
																									},
																									{
																										const = 1.75
																									},
																									{
																										const = 0
																									},
																									{
																										const = BaseEnum.SpeedRateType.Mid
																									},
																									{
																										const = false
																									},
																									{
																										const = 2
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
																					id = "96",
																					class = "Action",
																					properties = {
																						{
																							Method = {
																								func = "turnToTarget",
																								params = {
																									{
																										field = "tTarget"
																									},
																									{
																										const = false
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
																			},
																			{
																				node = {
																					id = "93",
																					class = "Action",
																					properties = {
																						{
																							Method = {
																								func = "playPhaseAction",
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
																										const = 0
																									},
																									{
																										const = ""
																									},
																									{
																										const = true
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
																			},
																			{
																				node = {
																					id = "95",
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
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}

return PBT_Wild_10421_LoveFollow
