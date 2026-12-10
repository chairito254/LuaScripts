-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\ParmonBehaviorTree\\SubTree\\PBT_AutoCombat_KeepDis.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local PBT_AutoCombat_KeepDis = {
	behavior = {
		version = 84,
		useForRoute = false,
		agenttype = "PetAgent",
		name = "ParmonBehaviorTree/SubTree/PBT_AutoCombat_KeepDis",
		properties = {},
		pars = {
			{
				const = 0,
				type = "float",
				value = "0",
				name = "goBackDist"
			},
			{
				const = 0,
				type = "float",
				value = "0",
				name = "CurrentDistToTarget"
			},
			{
				const = 0,
				type = "float",
				value = "0",
				name = "CurrentBoxDistToTarget"
			},
			{
				type = "vector<float>",
				value = "0:",
				name = "posA",
				const = {}
			},
			{
				type = "vector<float>",
				value = "0:",
				name = "posB",
				const = {}
			}
		},
		attachments = {},
		node = {
			id = "53",
			class = "Selector",
			properties = {},
			attachments = {},
			children = {
				{
					node = {
						id = "28",
						class = "Sequence",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									id = "70",
									class = "And",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												id = "69",
												class = "Condition",
												properties = {
													{
														Operator = "Equal"
													},
													{
														Opl = {
															func = "checkNormalAttackByTags",
															params = {
																{
																	field = "selfId"
																},
																{
																	const = 0
																}
															}
														}
													},
													{
														Opr = {
															const = true
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "71",
												class = "Condition",
												properties = {
													{
														Operator = "Equal"
													},
													{
														Opl = {
															func = "checkIsInRangeAndSectorTgt",
															params = {
																{
																	field = "selfId"
																},
																{
																	field = "masterId"
																},
																{
																	const = 120
																},
																{
																	const = 240
																},
																{
																	const = 10
																},
																{
																	const = 20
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
														Opr = {
															const = true
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "127",
												class = "And",
												properties = {},
												attachments = {},
												children = {
													{
														node = {
															id = "129",
															class = "Condition",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		func = "checkTargetLabel",
																		params = {
																			{
																				field = "tgt"
																			},
																			{
																				const = 2
																			}
																		}
																	}
																},
																{
																	Opr = {
																		const = false
																	}
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															id = "128",
															class = "Condition",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		func = "checkTargetLabel",
																		params = {
																			{
																				field = "tgt"
																			},
																			{
																				const = 4
																			}
																		}
																	}
																},
																{
																	Opr = {
																		const = false
																	}
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															id = "130",
															class = "Condition",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		func = "checkTargetLabel",
																		params = {
																			{
																				field = "tgt"
																			},
																			{
																				const = 5
																			}
																		}
																	}
																},
																{
																	Opr = {
																		const = false
																	}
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
									id = "55",
									class = "Sequence",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												id = "63",
												class = "Selector",
												properties = {},
												attachments = {},
												children = {
													{
														node = {
															id = "61",
															class = "Condition",
															properties = {
																{
																	Operator = "Less"
																},
																{
																	Opl = {
																		func = "getTimerValue",
																		params = {
																			{
																				const = "moveTargetBackTimer"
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
															id = "62",
															class = "Condition",
															properties = {
																{
																	Operator = "GreaterEqual"
																},
																{
																	Opl = {
																		func = "getTimerValue",
																		params = {
																			{
																				const = "moveTargetBackTimer"
																			}
																		}
																	}
																},
																{
																	Opr = {
																		const = 20
																	}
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
												id = "64",
												class = "Action",
												properties = {
													{
														Method = {
															func = "startTimer",
															params = {
																{
																	const = "moveTargetBackTimer"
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
												id = "126",
												class = "Action",
												properties = {
													{
														Method = {
															func = "moveAroundTarget",
															params = {
																{
																	field = "tgt"
																},
																{
																	const = 1
																},
																{
																	const = 0
																},
																{
																	const = BaseEnum.SpeedRateType.Fast
																},
																{
																	const = true
																},
																{
																	const = 0.5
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
												id = "119",
												class = "Sequence",
												properties = {},
												attachments = {},
												children = {
													{
														node = {
															id = "72",
															class = "Assignment",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "posA"
																	}
																},
																{
																	Opr = {
																		func = "getPosition",
																		params = {
																			{
																				field = "masterId"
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
															id = "73",
															class = "Assignment",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "posB"
																	}
																},
																{
																	Opr = {
																		func = "getPosition",
																		params = {
																			{
																				field = "tgt"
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
															id = "118",
															class = "Action",
															properties = {
																{
																	Method = {
																		func = "moveToPosByLinkLine",
																		params = {
																			{
																				field = "posA"
																			},
																			{
																				field = "posB"
																			},
																			{
																				const = 2
																			},
																			{
																				const = 3
																			},
																			{
																				const = 5
																			},
																			{
																				const = true
																			},
																			{
																				const = 0
																			},
																			{
																				const = BaseEnum.SpeedRateType.Fast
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
												id = "75",
												class = "Action",
												properties = {
													{
														Method = {
															func = "turnToTarget",
															params = {
																{
																	field = "tgt"
																},
																{
																	const = false
																},
																{
																	const = 5
																},
																{
																	const = true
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
				},
				{
					node = {
						id = "25",
						class = "Sequence",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									id = "26",
									class = "Condition",
									properties = {
										{
											Operator = "LessEqual"
										},
										{
											Opl = {
												field = "CurrentDistToTarget"
											}
										},
										{
											Opr = {
												field = "minAttackDist"
											}
										}
									},
									attachments = {},
									children = {}
								}
							},
							{
								node = {
									id = "27",
									class = "Condition",
									properties = {
										{
											Operator = "NotEqual"
										},
										{
											Opl = {
												func = "isGoBackCd"
											}
										},
										{
											Opr = {
												const = true
											}
										}
									},
									attachments = {},
									children = {}
								}
							},
							{
								node = {
									id = "14",
									class = "Sequence",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												id = "39",
												class = "Selector",
												properties = {},
												attachments = {},
												children = {
													{
														node = {
															id = "37",
															class = "Condition",
															properties = {
																{
																	Operator = "Less"
																},
																{
																	Opl = {
																		func = "getTimerValue",
																		params = {
																			{
																				const = "jumpBackTimer"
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
															id = "38",
															class = "Condition",
															properties = {
																{
																	Operator = "GreaterEqual"
																},
																{
																	Opl = {
																		func = "getTimerValue",
																		params = {
																			{
																				const = "jumpBackTimer"
																			}
																		}
																	}
																},
																{
																	Opr = {
																		const = 20
																	}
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
												id = "35",
												class = "Condition",
												properties = {
													{
														Operator = "NotEqual"
													},
													{
														Opl = {
															func = "checkCharacterState",
															params = {
																{
																	const = "SPECIALDEFENSE"
																},
																{
																	field = "selfId"
																}
															}
														}
													},
													{
														Opr = {
															const = true
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "67",
												class = "And",
												properties = {},
												attachments = {},
												children = {
													{
														node = {
															id = "36",
															class = "Condition",
															properties = {
																{
																	Operator = "NotEqual"
																},
																{
																	Opl = {
																		func = "checkNormalAttackByTags",
																		params = {
																			{
																				field = "selfId"
																			},
																			{
																				const = 0
																			}
																		}
																	}
																},
																{
																	Opr = {
																		const = true
																	}
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															id = "68",
															class = "Condition",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		func = "checkIsBreakST",
																		params = {
																			{
																				field = "tgt"
																			}
																		}
																	}
																},
																{
																	Opr = {
																		const = false
																	}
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
												id = "15",
												class = "Compute",
												properties = {
													{
														Operator = "Sub"
													},
													{
														Opl = {
															field = "goBackDist"
														}
													},
													{
														Opr1 = {
															field = "attackStopBoxDist"
														}
													},
													{
														Opr2 = {
															field = "CurrentBoxDistToTarget"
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
												class = "IfElse",
												properties = {},
												attachments = {},
												children = {
													{
														node = {
															id = "41",
															class = "Sequence",
															properties = {},
															attachments = {},
															children = {
																{
																	node = {
																		id = "18",
																		class = "Condition",
																		properties = {
																			{
																				Operator = "Greater"
																			},
																			{
																				Opl = {
																					func = "getRandomInt",
																					params = {
																						{
																							const = 0
																						},
																						{
																							const = 100
																						}
																					}
																				}
																			},
																			{
																				Opr = {
																					const = 50
																				}
																			}
																		},
																		attachments = {},
																		children = {}
																	}
																},
																{
																	node = {
																		id = "40",
																		class = "Action",
																		properties = {
																			{
																				Method = {
																					func = "startTimer",
																					params = {
																						{
																							const = "jumpBackTimer"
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
															id = "17",
															class = "Action",
															properties = {
																{
																	Method = {
																		func = "jumpBackByLinkAngle",
																		params = {
																			{
																				field = "tgt"
																			},
																			{
																				const = 45
																			},
																			{
																				field = "goBackDist"
																			},
																			{
																				const = BaseEnum.RootMotionSyncPointEnum.AICustomPoint1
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
																	ResultOption = "BT_INVALID"
																},
																{
																	ResultResumeOption = "BT_ResumeTree"
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															id = "19",
															class = "Action",
															properties = {
																{
																	Method = {
																		func = "jumpBackByLinkAngle",
																		params = {
																			{
																				field = "tgt"
																			},
																			{
																				const = -45
																			},
																			{
																				field = "goBackDist"
																			},
																			{
																				const = BaseEnum.RootMotionSyncPointEnum.AICustomPoint1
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
																	ResultOption = "BT_INVALID"
																},
																{
																	ResultResumeOption = "BT_ResumeTree"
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
												id = "65",
												class = "ReferencedBehavior",
												properties = {
													{
														ReferenceBehavior = {
															const = "PBT_AutoCombat_NormalAtkCombo"
														}
													},
													{
														subTreeProperties = {
															{
																Name = "CurrentDistToTarget",
																Type = "Self",
																Value = {
																	field = "CurrentDistToTarget"
																}
															},
															{
																Name = "CurrentBoxDistToTarget",
																Type = "Self",
																Value = {
																	field = "CurrentBoxDistToTarget"
																}
															}
														}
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

return PBT_AutoCombat_KeepDis
